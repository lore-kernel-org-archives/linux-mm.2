Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE085606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HvjLavOL;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qJ3apEeY
Received: by kanga.kvack.org (Postfix)
	id CF5236B00EF; Fri,  4 Dec 2026 20:52:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA7166B05B1; Fri,  4 Dec 2026 20:52:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B94A36B05B2; Fri,  4 Dec 2026 20:52:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E37F6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:52:14 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2CF3414063A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:14 +0000 (UTC)
X-FDA: 85508254188.29.6143707
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.79])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1D6F1C0009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:10 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=HvjLavOL;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=qJ3apEeY;
	spf=pass (imf28.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.79 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796435532;
	b=biXGM02tjfHgI2jo3MwAySV1CIHAeDj1853QOasyVzQ7WUkJGeGn5kqEDZAAOo4aIxQeov
	DXJ+wvtKeE5ROuAuDOUgbwOWN8rjb42e0LeEW41CEmirIMInJbKXpfyQcq4DahBJhyuPns
	eLU1Kkjv+hoFx3+19+Hv/tlhGv6zg9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796435532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=MCsHTfvwoNP7rhg3sTg9CgEA6wqmwa1FiBvTncCz92M=;
	b=AGgvTrNmM+9UIx7+V9n4YAUBmnYvgXaq3QVaQqLmjoxSUscjxkE0UWjXsDcJ4PvQANoY3r
	SXI19q1WjX2hi0SFq7+gixwfVCE3vXzt7ArTczUwv1EtzUVwEVNDeQxykCaY+5QKXghZwF
	AreYoC/0XEz98hyiY0kCEBa+4KTMX40=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=HvjLavOL;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=qJ3apEeY;
	spf=pass (imf28.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.79 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435525;
	bh=k5zzONZdxwzeOX8qvHRGMJMdmlsegkS05G67nqdb+jc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HvjLavOLvWb653JDooHKIkWndzIC9m0ZiZ1nORA++LkbJPoNYNkYl40j4tyuW/ufe
	 xGlw99GBmTnapY3aoCJnuEeJp9qpsN8Vbi31SS4E3ASfQqpZkcpsxRSqbqs3MnqKxZ
	 m8yRyo8YCjKyIe34vUkQShncbdoo43VgmuaYurDIwTukHRD3sMGYzzPFsWy0hSfnat
	 cToimKFRYC/oCxZv8YHu8+H1/RY/ngcs1y8GLPph2MA0V9vKdi4lYZtjcr6TNprIcN
	 juwOipXWqe6z0M9nkJ2t7miJ3F8GVbr3/ZCmSGuz7BElnaJF4UxYtQvXhxK1N3N0A7
	 SKWsl7sTJ2Hvg==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id 5LXkfyGzQt2a3knsIADiEg
  for <linux-mm@kvack.org>;
  Sat, 05 Dec 2026 01:52:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435525; bh=k5zzONZdxwzeOX8qvHRGMJMdmlsegkS05G67nqdb+jc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qJ3apEeYQPVS0cGJqiXfxz9YVLbEspNeAJieOYsoJSoLIaPNQ9zQ4bL0FKw9Muc/P
	 kzyef8QXuHL6zlYMdfvLuBDti/vfWzZNI5shHnmwrCsxp/9TaxCvdR9lDzhBQm72mf
	 HtG79W09mjM28E8+4DEOJRIupwGukPLzH+ougwz1ZdkAe1+3QiD3C4O2rTzyzsfFOC
	 cdWGcetNk8KLrXVax3bejOcxMI9jOgokJmVtXdaR4P5jH62qNJjGa0qHJewOWNq9Tg
	 erOxSfcFedh9lPEronsuB7oUPp2WfnII8zbvg+O5ySShfYl+Uzlq1ifTwciQS3K6bG
	 u53e9c07YO53A==
X-Session-ID: VBlzKcjCRjmBViprLSFV0Q
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swnmFAMlFqJZ+HmdKouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id VBlzKcjCRjmBViprLSFV0Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Sat,  5 Dec 2026 10:52:00 +0900
Message-ID: <cover.1796405525.git.kyuwon.cho@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: sed8dkm8sgehb4qjtqxkctpqzq1f9dm7
X-Rspam-User:
X-Rspamd-Queue-Id: 1D6F1C0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796435530-924300
X-HE-Meta: U2FsdGVkX1/SJixy/boY3uxJxbcacdrNWHcbZfH5tvCg5+c7PCKcxXespsLsOecG0uASHqHE+g1sMi5dBngDhBdhm0kM1q4w7XCxB/XsrTFxTtY6I+68YPV4trYfsQjL9/lIE44TbKE0N0lqagBxTHalB+0lMZWYoth5KzEVF1YOCT4bPnCuvnaFR4TGhpdxBmVPhPW4mMcH46r4FXQcYCGb28KBaKMoZG4Mpq1eTFy4JrKxvWasNSYM4kipTBpTCjPvnNbp7+lBK5YUx3dWG/PX2ETpXmnfRb52shu0V9ulN05R9kjQ3VCRL8I6zPJ310+lKDvY366WMF5v1cG7/6K1IIX95QnxzqibN1iUxmNCzDypJyv6AoqQivS6RzatHfNydNafeIQuKBrNSMRMkFsc+bIMrn57HWvSOAzrpHrrs5jUE9di0PJgfaXyAoDDomj0/JVVSjAYskNDgn0e+alr6Vtdaarg3+7RVLT6w16qrUdlrhFx+tzgTHyLUr7YAW0nv0PEQ4Qbv2FC8ir9YUW07M7vhSrCYlEErn/Rbbdc/xTBg9fIShEm480p+4kzyIFt8obHzFkt84GtyJyYIvf2ZJU9GROLcieFL77mTk6qMWWwhzFc0edhgTIbb1em8O8dh2mWffbsSTxGihBqYm/jkGlvRf2Vw1GGbEKW+opOJLLmM1rjr+tIBZrk46LrTcBCOVV386RVdWWU3FjwKaIGMdLiKVKA7ukddwUBTMUHUQ1Mq2T5cuzIUMzUZvsVDhgsZu8dj6fkbu0qLmA/MUaJoiIpbN3jNQAqehhLkHNXqKUV+s0BEQgSoBNFPe4TLr2fPBumSlNElnd+9x50GZvv3pCupDyaPlR33fLjdldFTACQ3ZCW0ZbWK8IVha6EQ4rJrxoXZpKKslBbMdLJO21Or0hoLwUgv9qzSgLvV1rxfZ0PiOm2EzU2IyD4GIz6+IomU1ItQSTawp5w9fI
 l6Hwn2yl
 cZSEs/MJH6xaBqQHoaEW0m7uEnIb8jNS3Cl0fRdwshKNIpxgE14FmSdjpWT/hKLDtMZ8SzjCVSzO0PMPgwqtqo8ui0poKd7kxoqmonIRhV1p8yqJ0N81L/B/UhUqnvUnUr4sT7VyLNQY4uJ/JuU9qi7Qkxlo2nxYoWiYa4w5yxvgzQgBHpELOxqeO08VoMJ/lqWM2I8cfxkcRmp2ReDLAbY9ViTs4OOMWA9ns0HjDXdAWMxCeYKULNf8hCZ9vy7rfWNrRFHfQ9VZiFClJVLSEZen4KWUIVWp9dvbuRKE/ZWKNE/tIIgJovj2oL6qoRSZQASUGNRpqe4hHl9o5kXVaBYj2a8lbJ+waxg3sSHWtbEHFBOCZbKwvb6xx6BNZw8yKKizLWPMTbL1nUR5R8AVS4T/tYWeEEYE8FbZ3lFKAODboPphr9IwX8LpNi83tS85SnhZ0VSL81FbKp7GmCAn7qT8v3eGTaHD8vNnfXFoJh+9gH9xO55Cn2QN2xbJVjUuW/+ZKp2JHne7/4PGo4DYlvs4rm1ZFQjfeB+T91xJBRt6a8ziFu+IWxDzizqYJZvnEl31BZdqdUM4sZKD9+UdNzvY/+XBXl2HGMYCQTS0UdWyenkXK7tt++OrE4Wn2PIB8qOmU3BeVX/7Ol7A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The four physical-address DAMOS action walks advance a page-aligned cursor
by PAGE_SIZE or folio_size().  If the physical end of a region is near
PHYS_ADDR_MAX, either addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can affect unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate each converted end once before its loop and saturate every
PAGE_SIZE or folio-size advance at that end.  Keep the fixes split by the
commits that introduced the walks so they can be backported independently.

---
Changes in v3:
- Restore the impact description, including the indefinite repeat, using
  wording suggested by SJ Park.
- Hoist each end calculation before its loop and fold the separately
  posted endpoint optimization into the fixes, as suggested by SJ Park.
- Correct the Fixes tags after SJ Park noted that the pageout tag was too
  new.  Aveline Noir identified the commit that introduced the pageout
  walk.

The separate endpoint optimization can be dropped:
https://lore.kernel.org/all/179636379461.1106205.7227742056101745798@skku.edu/

The v3 plan discussion:
https://lore.kernel.org/all/179640027323.1616253.15840107925779563493@skku.edu/

v2:
https://lore.kernel.org/all/179636379461.1106205.17118044826561378975@skku.edu/

v1:
https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The sysfs test case was posted in the v2 discussion:
https://lore.kernel.org/all/179640027309.1616249.12163670586345074790@skku.edu/

Kyuwon Cho (4):
  mm/damon/paddr: prevent address wrap in pageout walks
  mm/damon/paddr: prevent address wrap in LRU action walks
  mm/damon/paddr: prevent address wrap in migration walks
  mm/damon/paddr: prevent address wrap in stat walks

 mm/damon/paddr.c | 52 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 16 deletions(-)

-- 
2.43.0


