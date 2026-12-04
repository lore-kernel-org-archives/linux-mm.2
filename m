Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DCF4606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvE+nMEM
Received: by kanga.kvack.org (Postfix)
	id 72E1C6B05B7; Fri,  4 Dec 2026 04:39:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DDEF6B05BA; Fri,  4 Dec 2026 04:39:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A5496B05BB; Fri,  4 Dec 2026 04:39:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E1CD6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:39:16 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BD463802F4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:39:15 +0000 (UTC)
X-FDA: 85505802270.15.ED459FB
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf23.hostedemail.com (Postfix) with ESMTP id C49BD140010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:39:13 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YvE+nMEM;
	spf=pass (imf23.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377153;
	b=YMgZ6utN4w7FzWGEBF8DEiBea4b+JSfF4vBFUGmWN4CQmfFAaETXYgX3Qg56TLaRTka7rC
	VShlhX39jFIRaXt1K9OChLnhHPSpsGRXH5eWvBhEv35GmyjZ2L6FXZ7WCa7PePNwS+7g4v
	M7b8PoL+IFMiPy3G9Bx8d0IuM1vTIcs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377153;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fcTAFNwI9D/bzvGFgxqJ43r3O7QCzr42aQg52hzCWg8=;
	b=6jf229zQ9FJnDzN8rMfWWOLroJNsfvTauC9+quE1T65Rwtug20kBe3mQbhP25FgpPtFbiZ
	aewql86e3Ud6FoL8fz+649mkcQo1j+UfpxkI5JoonglftxQkUbPGP0ji03vni4eC2gG6g1
	N17eTwbhyhtaLVgAJQwPjTYLkQWoseI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YvE+nMEM;
	spf=pass (imf23.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4767315e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377152; x=1796981952; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcTAFNwI9D/bzvGFgxqJ43r3O7QCzr42aQg52hzCWg8=;
        b=YvE+nMEMQgCOUqqG36Y2DI8QbEKu2cPCnC+xrsS3VQ6UyYmvkZtkTYFF0NhJXZvD4B
         q9HwLFTQyLK2dmPXgqyru2c4C+tu5XC0CCPMl/wzsIAEtoPkMs9yrpAPhqnH67xBpNiO
         QSU/DJM/Ko5Q/h3RSdXjwutAQWWGh0hlkWzgfTnxxha/dv/jfbGTszL0Q83+ujLC90kh
         P1hjAUfBf5TAgHjLgOPsDthd734MLZO4d7PJ0NHYdvl+un/k8tuRfd/hiB7oi5VPXfPy
         FNBvG3YJe6DRFKraMgx6RywYTrZLX42mBtoXD2ksMX2Ne7wjJb/pyrbO6uAafqi6YtoJ
         dxbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377152; x=1796981952;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcTAFNwI9D/bzvGFgxqJ43r3O7QCzr42aQg52hzCWg8=;
        b=g7iJpeFFVJXjFytSm8TdHbImKQw76yb8VXeUHyVlA5QD9gFcAtV6wc+0Cz3JeD/7wV
         9zrBAtmcOlnnVZCpJonIPnGANBH4n/TkTEMHChJ21/dse7Ltp9RlhN3rV1pBiq29mX9j
         IcUIT5DlSoy5+ecToEix4fSZGGhIGwxozpKI+1VKFKP1+S3t6DMvKff7PDOrFayJAPRD
         m21oUQJMc0b7ylZA7Ekp4y4xNyF3G2RQ+qN0ozUqM09FyMrJ2PkfB5ovSXi9Fe5iOMY0
         QRrZOx5/0AEyE/yxS21W96F6yYbZvvmmX3CZeBes9osYTXENO2UgDhqRryOvfoFlPXuX
         5RVQ==
X-Forwarded-Encrypted: i=1; AL+hErEAV8MTSkciadnLFXQ2GW3sspGFMCHl17hboSNZR49AcLTwtcksuQqeHjEDWoo8ehkTwggeEGhwSg==@kvack.org
X-Gm-Message-State: APuU4Z9y/JY+O/7UX5+2Sxp0PdP4d7LJAW5NQ+bjZ44ri/U/0Le31aPe
	pBCG0tlAmGD+Avk6m3nUn3Ed4rVKZ0iG4Kl9bVxKoqadm37ilXxxGEuh
X-Gm-Gg: AZFdTZf7nHPgAo1Kw24PHOfGZB9pMo9TEgOwMtLtQff0occliRoFgni5iocPW2mrOAs
	AS1uCf91/GCVTj/paREH6B+gy3neyNBPErb/cML9lK2xhjzulbfbeD4B15l4hGqImRgp7ByISYf
	ez6HH+BcbzoAQRhUdjh3kjMNTuI8dufdaMNJbXEK+puWy9gWXRYuNLxEDUS5LxWYOFv8EKoAede
	UsrkjYEIIYhHYXaPjErg4fwmKl8x8fh+SrE6vsrSOyleYOK1kBUAlCb74j6Ll1/5lj79+4VYieP
	rX3QcpUjoV/lfDFaOpcbS8xLyA+S3wfGM8BDXtIU/kcHYfG266doRr11w+tgij0fTPiN4to0Cx8
	tNHbrqbBg6p1j73uRW2Wxl0cF+QnI87j81Tdj22RrKWe2EnxLOtLPbM3TgK9FyoaYGAeQFv4mYO
	1xYyLtl0suhDFojBsEPpiQDOzZj6/2uMbtcZXr4SdB+JWpArR8lAQ4dxY5U5G58A7+hpp4a0h9I
	sux2oX9qZkp1DjsXSvDBNXtxMKp5W5pi7IWqllZXirnvTNWy1Eel7JCmlSSGKfL8GFHF68DgFsL
	RhvIUAhRnZXLMSBi97LbyiJ63+JWmzeWEfbO12/ZFEaWycegFxiHQtE=
X-Received: by 2002:a05:600c:4703:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bbeb8bf3efmr27172405e9.7.1796377152201;
        Fri, 04 Dec 2026 01:39:12 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2aa993sm35425105e9.2.2026.12.04.01.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:39:11 -0800 (PST)
Message-ID: <ebea07dc-c525-4c72-a56b-dea401fd626f@gmail.com>
Date: Fri, 4 Dec 2026 10:39:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ww31pht1t5nhd91sesw8o67xckwpg71n
X-Rspam-User:
X-Rspamd-Queue-Id: C49BD140010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796377153-129844
X-HE-Meta: U2FsdGVkX19dedKxfrYK09rqRVDZcFEzOmuBWQu5EKSuOsou4U6rd2n5mf6R0U40nIFQe0AI/l1vNqCtNCYRxzwTjz2MRnYzPOumGgehR8PtNmFhHD6Mc6en1MH/YAY46OSUTNSLClY2T+PJ1YUQpC5Utvan9J0Zt7k/7OpemxLDhh6FKCOmnea8+lacECubSlzihYuqCqri9oNzRfge7PNtZ5rKqRKqf40oERI5lcrlrELREil0KVvgxRvCF+mVeVGmwbxWuC9p/elN26ACNzaHYbch2OWWx1dFLFXKTaquvzfE9FUYh9JkW9EGldHANpJYdGv7b9pqXCl0iVByrbl0FTkEmaV+Zktd6SUEDTy074M0wuDCSrSDHwZFa/eMcdiNRIaO7Q338n1mTzFwfQV5JJDoWYY46gv7oycnrM4LfKOfgAQ5ELhc32ir5audw8PnnXbkrR5TMIkwRKoywc3BK1yvP0YBZOJ8tHHchZ/P+37lvEbpbNWwc1TLIieHdL0j+cT8FFW1OB1w8okHrkC9WZikqiljEBjxBsE9QVDXasSCk72ijQ43ocVqewTa3kKuT0e7AKxa60kpxjqyPwt9E1eBqIQbv4MaSfD7Zukb6v/FMZouVDJSifw0JAZKRAV9z5Vcm5lYr/Eg7iU7g8PFq9A3DRP7BiySI2dqiXVs0X4FxD6EEGC5xptymPsInG352Y+fBTRrngpO0Cg5mwh1BUMeqGZ8YWmtQg4IsrMHHR8eHzSyjgUFLLazh5if8hSt6b+W4GJXRoulWeSpIag86RvXyhk4X9mSg1xj9tPi38XnPSYKMfd3/T+2dMf5FIgHe421TbSiAGcLcRIX408NFPLGN8VPaBTwWhHjvd6OsdOEwIbMiPpIZWTQpXAuszSpyEDF+Ei1/tcwjbgFtfycldsWU8Qzq9nUfTf9uDA9pecEvDYM15VdNqWxZCUX+dkQB/orTVd7cfcsZzM
 fpm2IM83
 BWBnt79LK27V9kek5EOnEx5RNrOe+6PgGK0LEVSe6JQ3P3qIm13a8uUF2jkzRG9uPcuVTLQ5jMe9RTGiHHsjApYNr6ul6Uzq48aFJl/g467l8tPEcu6hw+tW8f7mDHZ28DoI/8diuPG+M9phVoYCokHZQvxLSih+ehYqMCtoWvA4ul/BRxbGwUxBJnde/GPnqKx2JFJHfB6Tt9ls1/wYL7wKFz9zK4E37zSUu9JYUjL6chwr5PKWnJ0hvBiOg2/gjkBZv4NQebxZ00i2HHwkkLMnsN9RhiLMqKxF08eh3hiBxbQzYLe9s4BHwymfTj63/0arnLGx4wikRztE98u7738O0wcmUjdOniuIfl1nf/gabUyVFlii6NnwiHzUqDqwUzLB9M8dlYDZ4TNNdewx1MqOS7NYy952lHK53fJCpti55Cxw5/L9ft91XHHmLQIwG3lCmhAediZo8N6JI9wo2gMqrF9cotgrJCDFEr5qd4R5ngmGbXehPSu0grsOzDyKgcFDNvM0H2dRA0ZLU6XFbiwz0s/FlxzxuI1Xd8iREX1kmZ0lF+5r1vYdFMteT4/vDlf02CEUCpIqR4f5yZLuWQwKHQ5OLTwXRmUOizWsiF7G9H2OAfB/Tzs9ZsMO3ErwIoj8Iu5AsbUCdjqUZlNxP9AiTzGSIhued6ii2B7m2/BsXEpo6sEPN0yg8KcIYOS3YErUNeXKf+p41OnL4pFbRJdS8R6zMkqadikX8C/y0FA02ZuPaJoBlHJBE5yoFFt/vm5AEKMKmYGqa+OjbeZv6jhcyO8kJvDub81U+4QADlSVjIKvtqn688OGpLA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 6:15 PM, Mike Rapoport (Microsoft) wrote:
> uffd_test_ctx_init() returns on errors without unmapping the test areas
> it has already allocated, and userfaultfd_open() leaves the userfaultfd
> open when UFFDIO_API fails. uffd-unit-tests then skips the test and goes
> on to the next one in the same process, so everything allocated for the
> failed test stays around until the end of the run.
> 
> For hugetlb, the leaked areas keep their huge pages reserved, and the
> following hugetlb tests can fail to allocate their areas and get skipped
> with a misleading "memory allocation failed".
> 
> Unmap the areas allocated so far when uffd_test_ctx_init() fails and
> close the userfaultfd when userfaultfd_open() fails.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-3a91f55a-ede8-4950-bbda-cd0b03f9076a
> Fixes: 1c8d39fa7b63 ("selftests/mm: call uffd_test_ctx_clear at the end of the test")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

