Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D671B606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 02:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/AEoq52
Received: by kanga.kvack.org (Postfix)
	id C05246B00EF; Mon, 28 Dec 2026 21:31:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB4EE6B05B0; Mon, 28 Dec 2026 21:31:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA5396B05B2; Mon, 28 Dec 2026 21:31:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 820166B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:31:23 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DCDF01407DC
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 02:31:22 +0000 (UTC)
X-FDA: 85595444004.26.091FE06
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	by imf09.hostedemail.com (Postfix) with ESMTP id F2C9F140011
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 02:31:20 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="k/AEoq52";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of r772577952@gmail.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=r772577952@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798511481;
	b=VnweDNuOcbj9wB8pZdGKZRwZa1F/mQmx7EhqerFuPLf4oImC5TTrQ8jaDU3wJn6rmlpIsb
	7lJpIL27fFZbXdWR6MWYUOoYFtEKjLnkAsYYU+wWpASNnKU+2/Xa+j9GtIl2KCZrs2Iex1
	hbx2QUflDOVJmH0aY8MsbGqghHLKKB4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798511481;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
	b=LgXSia4tYMUL4X/dpVm+q5IVUB5x1ytwRsM/iFf+6eZAErQLGAQUTpCQE1kJ+yxEsImX3V
	eORZeZ4Xbapt3awsqXWhpqpmk0wv2rRg9PuM+RSEMvQbc7O+f110wWLK+R29Ol+7H3XCOR
	jcsWMgll22hNE6z0iOBXOxga6TlOCP0=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="k/AEoq52";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf09.hostedemail.com: domain of r772577952@gmail.com designates 209.85.160.170 as permitted sender) smtp.mailfrom=r772577952@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560a9616537so41311001cf.3
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:31:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798511480; cv=none;
        d=google.com; s=arc-20260327;
        b=MtnE96xtB2HmaPG5GOlMvSQ4Cv2KsZVyhS1w9OraUcvlDELI4hgtrZrAQDaQYOUod9
         40YXAlWUkPUabY2+mU38+ZBKNQ9C48JW4BRzAHnq1+5R/5ontCci6/OMUZrmrwPa7Gyt
         Y9GVndcUdHD1FJJK4NFIv2bus6vWpob5kA41SnsTD4SehqaBrG84/C9vKJad8c9tuRpn
         sKT5AqjQLB+MY1uMNdXo0BOpESe8Zl2frS3V+fWzUkEzU/tImeUKlO8fPMlxiE/EpxBn
         tiQEUKXmXqrU6GK0ExZOr59zuc6Zi3VVkifGhN7nVqppE4uu7yTK8pWIP0376M/lD1yN
         oeIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
        fh=Xa6hKjv76Yac+gvl/AJ4HtykTLX41AqPuvoB9LnPQLs=;
        b=C80SXdpuGr3v3/7+BvFD/zDH9LD3rdnMTOyEmjv3EFbM5KtnHFDBqWjMCCrf5Hsb7S
         k76UQTtjumDo4oTgYtPDmBlaEon2Qoo2/STbHy+N3KVksPs/ZBUj29mVWe+/AtviW03f
         cO9McO8UV7xJbFy68WThYpQqAZn32lRr4ys1nDl29QwGROUKTmtM3Tj+ieDKuWGR3t12
         THkB8ih38ade0JjSlVIdIMczqq4POXJjDqlJqCQACdSIoyfChmV+G7/titClgIZ2MbFG
         cuHRbJWu/H6si2vy8sPrdUXWs9KjJ5RpCFID3HrqxIja2bx6Uh5AzEmhqc89bTwAHkVd
         ZlOQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798511480; x=1799116280; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
        b=k/AEoq52emlRl6VK1TOAj7/rP0vaZkMfXfvAs047f1PXokG/Dzijk9tp9Tn6aBHPLw
         7Ub27/TsBprCgtz3ebbseDVyc/WH1NkZQ6DgFRAk7m55zUjzCpuMV+WNVV3LbxPLk2H6
         D8+F/aVYWRAOVUhX8VNUWDYlTjOXJ6HORYZkkojyHtq1BxY9mq284msclQnAW8//9RQw
         sFvv53m79zNcvxKwkl2vd66VFdCi7r9afQW5+T1KOmkxh9ioyuN/whO1NgkSRAxV1ZhU
         bHpNs5sxzFUgywubMcwa30cEa6aqOWHXonB4nzl5uHN6oCssxbswPFULKqNsIsahDkiZ
         6YUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511480; x=1799116280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jZ52dmKDZ+/a0a+rmdS+IAcaa/cb0H30YbxyT86Euwo=;
        b=NfctjimZCe0dgupxWrjsORChj28vimO/hwPfi/Dadm3dsk1KM4dgeAn1DljkqL9294
         u9VrP9tA82mguA4rkaTsyXm6jPxcqyMdVsSF3xbyRRYjQkK+APWeZDEEXguRXq0JA0zF
         Qkk24AbFkt/6sfmKC1LfBXesdkKdNC4mWpZHMvds/igkUT7tBWj3VV/K6uxrEXjQGk4g
         dG/9n8TeA0FFe2UWx7uDiOq34eCOGKhLfrchBQdtcWz7273v3UHgsFWtxd3E2zpMYZRd
         OETbvs7lJhY9NXtihqyGXAIE1bzgPclJHGospZ6FJlxjozQw00tWOhcFtIu6/pqw+sxO
         FMaw==
X-Forwarded-Encrypted: i=1; AL+hErFmC9SMzsdKZTNeSar+y8ZW70BT1ifeTzlOZMI2ILDb9T+X/8ek3qjalrTJs8NlJFhHnED30MU9nQ==@kvack.org
X-Gm-Message-State: AB4q+uHpQJmeK7bQbA1yWjSbbFuBh4Me+fVMFgICFE/7yjAq0e0Ia7F1
	q8jdRL+5bghYDbL7azXE3Xd+yl1IZfi9CZNUbxZEiyHEzGcyeqUcfyMwM3qsW6makDOA/6yXYE9
	cX9P34ufBYTW8E3cMOfxoxYur9/uXPC4=
X-Gm-Gg: AZFdTZdYx+4KIVAxFkixp4gf759pJWjPvJP5pJORZ72Ap6hpTecV8GSsOaQm7FixLuH
	V8ONxjMUShIbLMz4BuRnp/PGcRpjahvzPQ9IKL+YSsZgDr0P2QZBJxI/myZF6I6gGlFm+QPXmXK
	1G8lSfpXK0AH9sP41OWC/O26i+1TejgL5q//s8mkKiQIOMWAPMhUcQVH/MHKfn8idMSdWippZcN
	fHtbuzaqbMFfHAfYTqO+UZ/na8DkD18QR+g/AqP+qx5BHVgvECJglg5TCxZM6WMOHt6S3ljc47Q
	ztaWltJPNkateoGSgmIn/mPAceonYYAPQJT/BaxxG4mK5mzM1+KZ+3Wm/BXqkfdXVq/95+OlvHA
	bZrxG/Xcb/A0Ec1LIjCtdVWJxgTC4WfDacR1iDT+OVWglhIb3hYYn6gaO8Lo=
X-Received: by 2002:ac8:5dce:0:b0:560:472f:591d with SMTP id
 d75a77b69052e-5608f483a57mr366981471cf.44.1798511480028; Mon, 28 Dec 2026
 18:31:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227101045.1829312-1-r772577952@gmail.com> <azLtoUDlhRWUNc5V@shutemov.name>
In-Reply-To: <azLtoUDlhRWUNc5V@shutemov.name>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Tue, 29 Dec 2026 10:30:42 +0800
X-Gm-Features: Aa3M54p7mdBLoh7p2_W9BqETMJE9Roqkkyviw42DGdjOYv0uLrDZvO4rvtTjpPs
Message-ID: <CANypQFaZuH=0T_SnHWMgzFvfUPrGe1uRhP+V6stw8yqen1UEDA@mail.gmail.com>
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: wptyj89g9gauxx3xowm6ckquu5hpe943
X-Rspam-User:
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F2C9F140011
X-Rspamd-Server: rspam01
X-HE-Tag: 1798511480-208736
X-HE-Meta: U2FsdGVkX1/LdyyrqbPfE3HcmjoVM3qTZmIzURCgW+LaNFcnPYNQBs1Vx9ovjp67lU+BC8fkT8MmkyShhlXf13+KH1FOErOh/O8UEqyXiTbOThkO7P8/xCYN91XY3IFPuAZzunGnZ5KE2cA7GqHVntwqbrSxdPwEQ3oeBdJRovcIcLMs1IcJ8Z6ws/e/l/D3jgSbAySMUd5cD/WKCq4AWu+GIdTlv+xPzt45VeX1FD9DUxjXkkQueE8Wg0/uu7Xnnt3v8lMTsnKu9NsJsB3bzhrch5p+L042CTOj3THyD4KdxljYTEAp8IPmSWRhMvWHBa1G0QxsAn/Y/hQxAgpxpW7FuCBrVbQ0hBlunHTGp1fEav4y3PWiPIXXZbREShcowCJzkdi6lyZainxurPDJmURnvpLxA457W1VRx1OwGDYn0ImtQcsLJFBFOJo9uxaTd9AX/J5nzYCGdk3v3w/vhAesBUFgGvz/dxRnktu9xdf7vm8sIiJAKe+yVqSu7WbRdHRs8ifUi9L1nrMenTauy5EkJXNiZbpfpWr/27sRcRAKIbfqaogiOyl6UqYl5EmJq4i58pJFZ7da3+st9AoRQmRa2b6hIRYjlk7bFoPUUvzDbLtnuMbEiP/PBs8soCe33t3oQs7663KUsiKoxsbu8TE6MY82sfsH2fOmaS7DSYV8ggsej8reaqP60qwth+Um/Rqh961YwfjnSui5X2ZNj4hqhYHzlPILiZ2HfnEdHduvwHRsI3yNNuv867eWMyThaj+zkVaj9CCpHVJIgO88LFszT6StNyjXVS5/PCCNRDw5zGxNuwFjxhNH+bUggEMA+fheUbkMMF5r71c2JH5Sgri3ucSkSP6KqcVCo8IMlQTzguvJeop2B3AjDKtJJjkDstVPDutILJZjcJZ5uSOcKE/5seOYgW5EqT2fDCYQbng/QpLNJ9LNd8Eko7jREKdz85ZNcQ2CacePzS+5vKd
 gvxKN6jf
 CVTMMMUNgYn6AWr/uAcTuTydEARN3BEpQUN1k6cg8V/x+/a2/wvISl4Lf6oaEFaUEUNSgm4iiRXhNyZwTNpyTahfispHMppXf+K+LMo5GYE1c1cliqNStFhWQMF5WVS70Uqnts+XqZLOmweDy3y2tqbSSgWt91H99qfoDOJ84TfEVt5iB6cPWXR60bpYtmkvDofZYO098C4SCS42+Qlyd/65iur3fyWS26WCC47SLoOL0gYlayHrOTh1Y812t24pg8p9DmG2dSmbrYrKEAbWhBGMvAHxn2euIA99rprcBEd2HczeE5D50hqrO/Z/Qvcv2E8Q0ORk+ZRSeUJ4rKpAQ+mOLNx6p7lKw+RggpwkNxoeYMLX7HGC9dsuNZqSyf65klmol1dOo9TN9+HO73kG+OqLOo/fPBAdZRlNA+1ijotle4i80K89CYsLVRWjsgJwSPNl3WXuKSid//mU+CBNabc7Vbx5hXAZCa+NbUD7wVa0CW5sFZms2jLfixhE20BOntbh5rvEMacMEHEahCO/c+XJ5XUNs6KuK5blg0gjBAXdfLDexrs/b99F8qCzvUfrjKp1p/TRPS56d02eQdVQG/Ex77gbX9iqAk61MqLmTOdWm3TOOtBdQYmX8lrdUdi0bF1XUnKd6aqubtdl78WGLNGODwPp9Y/S5eWiS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:16:39PM -0800, Kiryl Shutsemau (Meta) wrote:
> Wouldn't READ_ONCE() be a better fit? That's what the other lockless
> readers of compound_info use.
>
> Actually, I think we can go back to PageTail() here. It was open-coded in
> 4de22b2a6a74 because of page_is_fake_head(), which is gone since
> 32c440d67e6c ("mm: drop fake head checks"). PageTail() is now just
> READ_ONCE(page->compound_info) & 1.

Thanks for the review!

I think your suggestion makes sense, and I will update these two sites
to PageTail(page) in v2.

Best regards,
Jiaming Zhang

