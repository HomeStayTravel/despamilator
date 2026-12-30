describe DespamilatorFilter::VeryLongDomainName do
  the_name_should_be 'Very Long Domain Name'
  the_description_should_be 'Detects unusually long domain names.'

  despamilator_should_apply_the_filter_for('http://cje6CgslLk0ds3Nnto7dj.com')

  a_single_match_of('blah http://cje6CgslLk-0ds3Nnto7dj.com blah', should_score: 0.4)
  a_multiple_match_of('blah http://cje6CgslLk0ds3Nnto7dj.com?x=jkhkh345kjhkhkj43h5jhjh45 blah http://cje6CgslLk0ds3Nnto7dj.com', should_score: 0.8)

  it 'should ignore subdomains' do
    parsing('http://www.gretchenmist.blogspot.com').should have_score(0)
  end

  it 'should ignore text with colons that only looks like a URL' do
    parsing('note:this:something.here').should have_score(0)
  end

  it 'should still find a long domain name after such text' do
    parsing('note:this:something.here http://cje6CgslLk0ds3Nnto7dj.com').should have_score(0.4)
  end
end
