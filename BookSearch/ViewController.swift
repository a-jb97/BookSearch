//
//  ViewController.swift
//  BookSearch
//
//  Created by 전민돌 on 1/8/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet var backgroundViews: [UIView]!
    @IBOutlet var searchTextField: UITextField!
    @IBOutlet var searchButton: UIButton!
    
    @IBOutlet var resultLabel: UILabel!
    @IBOutlet var indexBackgroundView: UIView!
    @IBOutlet var indexLabel: UILabel!
    
    @IBOutlet var bestsellerLabel: UILabel!
    @IBOutlet var bookTitleLabel: UILabel!
    @IBOutlet var authorButton: UIButton!
    
    @IBOutlet var bookInfoCardView: UIView!
    @IBOutlet var priceLabel: UILabel!
    @IBOutlet var ratingLabel: UILabel!
    @IBOutlet var pageCountLabel: UILabel!
    @IBOutlet var publishYearLabel: UILabel!
    @IBOutlet var genreLabel: UILabel!
    
    lazy var filteredBooks: ([Book], [Book]) = ([], [])
    lazy var pageIndex: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUI()
        
        indexBackgroundView.isHidden = true
        bookInfoCardView.isHidden = true
    }
    
    @IBAction func searchTextFieldDidEndOnExit(_ sender: UITextField) {
        view.endEditing(true)
    }
    
    @IBAction func searchButtonTapped(_ sender: UIButton) {
        filteredBooks = searchLogic()
        
        // 검색 결과가 있을 때
        if filteredBooks.0.count != 0 {
            pageIndex = 0
            
            resultLabel.text = "\(filteredBooks.0.count)개의 검색 결과가 나왔습니다."
            indexLabel.text = "1 / \(filteredBooks.0.count)"
            
            makeInfoCard(filteredBy: filteredBooks.0, bookListIndex: 0)
            
        } else if filteredBooks.1.count != 0 {
            pageIndex = 0
            
            resultLabel.text = "\(filteredBooks.1.count)개의 검색 결과가 나왔습니다."
            indexLabel.text = "1/\(filteredBooks.1.count)"
            
            makeInfoCard(filteredBy: filteredBooks.1, bookListIndex: 0)
        } else { // 검색 결과가 없을 때
            resultLabel.text = "검색 결과가 없습니다."
            
            indexBackgroundView.isHidden = true
            bookInfoCardView.isHidden = true
        }
        
        view.endEditing(true)
    }
    
    @IBAction func indexBackButtonTapped(_ sender: UIButton) {
        pageIndex -= 1
        
        if filteredBooks.0.count != 0 {
            if pageIndex < 0 {
                let alert = UIAlertController(title: "알림", message: "첫 페이지입니다", preferredStyle: .alert)
                let okButton = UIAlertAction(title: "확인", style: .default)
                
                alert.addAction(okButton)
                
                present(alert, animated: true)
                
                pageIndex = 0
            } else {
                indexLabel.text = "\(pageIndex + 1) / \(filteredBooks.0.count)"
                
                makeInfoCard(filteredBy: filteredBooks.0, bookListIndex: pageIndex)
            }
        } else if filteredBooks.1.count != 0 {
            if pageIndex < 0 {
                let alert = UIAlertController(title: "알림", message: "첫 페이지입니다", preferredStyle: .alert)
                let okButton = UIAlertAction(title: "확인", style: .default)
                
                alert.addAction(okButton)
                
                present(alert, animated: true)
                
                pageIndex = 0
            } else {
                indexLabel.text = "\(pageIndex + 1) / \(filteredBooks.1.count)"
                
                makeInfoCard(filteredBy: filteredBooks.1, bookListIndex: pageIndex)
            }
        }
    }
    
    @IBAction func indexForwardButtonTapped(_ sender: UIButton) {
        pageIndex += 1
        
        if filteredBooks.0.count != 0 {
            if pageIndex > filteredBooks.0.count - 1 {
                let alert = UIAlertController(title: "알림", message: "마지막 페이지입니다", preferredStyle: .alert)
                let okButton = UIAlertAction(title: "확인", style: .default)
                
                alert.addAction(okButton)
                
                present(alert, animated: true)
                
                pageIndex -= 1
            } else {
                indexLabel.text = "\(pageIndex + 1) / \(filteredBooks.0.count)"
                
                makeInfoCard(filteredBy: filteredBooks.0, bookListIndex: pageIndex)
            }
        } else if filteredBooks.1.count != 0 {
            if pageIndex > filteredBooks.1.count - 1 {
                let alert = UIAlertController(title: "알림", message: "마지막 페이지입니다", preferredStyle: .alert)
                let okButton = UIAlertAction(title: "확인", style: .default)
                
                alert.addAction(okButton)
                
                present(alert, animated: true)
                
                pageIndex -= 1
            } else {
                indexLabel.text = "\(pageIndex + 1) / \(filteredBooks.1.count)"
                
                makeInfoCard(filteredBy: filteredBooks.1, bookListIndex: pageIndex)
            }
        }
    }
    
    @IBAction func tapGestureRecognizer(_ sender: UITapGestureRecognizer) {
        view.endEditing(true)
    }
    
    // MARK: 검색 로직
    private func searchLogic() -> ([Book], [Book]) {
        // 검색어가 2글자 미만이면 얼럿 띄우기
        if searchTextField.text!.count < 2 {
            let alert = UIAlertController(title: "알림", message: "검색어를 2글자 이상 입력해주세요!", preferredStyle: .alert)
            let okButton = UIAlertAction(title: "확인", style: .default)
            
            alert.addAction(okButton)
            
            present(alert, animated: true)
            
            return ([], [])
        }
        
        // 필터링된 책 제목
        let filteredBooksByTitle = books.filter { book in
            return book.title.contains(searchTextField.text!)
        }
        
        // 필터링된 책 작가
        let filteredBooksByAuthor = books.filter { book in
            guard let authors = book.author else {
                authorButton.setTitle("작가 미상", for: .normal)
                
                return false
            }
            
            for author in authors {
                if author.contains(searchTextField.text!) {
                    return authors.contains(searchTextField.text!)
                }
            }
            
            return false
        }
        
        return (filteredBooksByTitle, filteredBooksByAuthor)
    }
    
    // MARK: 책 정보 카드 생성
    private func makeInfoCard(filteredBy: [Book], bookListIndex: Int) {
        lazy var genre: String = ""
        
        if filteredBy[bookListIndex].isBestseller {
            bestsellerLabel.isHidden = false
        } else {
            bestsellerLabel.isHidden = true
        }

        setHighlightedTitle(title: filteredBy[bookListIndex].title, keyword: searchTextField.text!)
        
        if let isAuthor = filteredBy[bookListIndex].author {
            authorButton.setTitle(isAuthor.joined(separator: ", "), for: .normal)
            authorButton.titleLabel?.numberOfLines = 2
        } else {
            authorButton.setTitle("작가 미상", for: .normal)
        }
        
        if let isPrice = filteredBy[bookListIndex].price {
            priceLabel.text = "\(isPrice.formatted())원"
        } else {
            priceLabel.text = "절판 상태"
        }
        
        if let isRating = filteredBy[bookListIndex].rating {
            ratingLabel.text = "\(isRating) / 5.0"
        } else {
            ratingLabel.text = "별점 없음"
        }
        
        if let isPageCount = filteredBy[bookListIndex].pageCount {
            pageCountLabel.text = "\(isPageCount)p"
        } else {
            pageCountLabel.text = "미정"
        }
        
        if filteredBy[bookListIndex].publishYear >= 2027 {
            publishYearLabel.text = "\(filteredBy[bookListIndex].publishYear)년 출간예정"
        } else {
            publishYearLabel.text = "\(filteredBy[bookListIndex].publishYear)년"
        }
        
        switch filteredBy[bookListIndex].genre {
        case 100:
            genre = "소설"
        case 200:
            genre = "에세이"
        case 300:
            genre = "자기계발"
        case 400:
            genre = "역사"
        case 500:
            genre = "과학"
        case 600:
            genre = "시/문학"
        case 700:
            genre = "경제/경영"
        default:
            genre = "장르 불명"
        }
        
        genreLabel.text = "장르 : \(genre)"
        
        indexBackgroundView.isHidden = false
        bookInfoCardView.isHidden = false
    }
    
    // MARK: 검색 키워드에 해당하는 부분 하이라이팅 처리
    private func setHighlightedTitle(title: String, keyword: String) {
        let attributedString = NSMutableAttributedString(string: title)
        
        guard !keyword.isEmpty else {
            bookTitleLabel.text = title
            return
        }
        
        let nsTitle = title as NSString
        let range = nsTitle.range(of: keyword, options: .caseInsensitive)
        
        if range.location != NSNotFound {
            attributedString.addAttribute(
                .foregroundColor,
                value: UIColor.accent,
                range: range
            )
        }
        
        bookTitleLabel.attributedText = attributedString
    }
    
    private func setUI() {
        backgroundViews.forEach { view in
            view.clipsToBounds = true
            view.layer.cornerRadius = 15
        }
        
        bestsellerLabel.clipsToBounds = true
        bestsellerLabel.layer.cornerRadius = 5
        
        let imageView = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 25, height: 20))
        imageView.frame = CGRect(x: 5, y: 0, width: 20, height: 20)
        containerView.addSubview(imageView)
        
        searchTextField.leftView = containerView
        searchTextField.leftViewMode = .always
        searchTextField.clipsToBounds = true
        searchTextField.layer.cornerRadius = 12
        searchButton.layer.cornerRadius = 12
    }
}
