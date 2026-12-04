Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7B50606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yebhX9VB;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=JU0UHiy/
Received: by kanga.kvack.org (Postfix)
	id 09FF46B05B7; Fri,  4 Dec 2026 11:22:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 078EB6B05B9; Fri,  4 Dec 2026 11:22:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED22D6B05BA; Fri,  4 Dec 2026 11:22:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CDB526B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:22:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9FCCAA04FE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:22:46 +0000 (UTC)
X-FDA: 85506819132.23.FDBE9D5
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	by imf26.hostedemail.com (Postfix) with ESMTP id AFBC8140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:22:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=yebhX9VB;
	dkim=pass header.d=skku.edu header.s=naverworks header.b="JU0UHiy/";
	spf=pass (imf26.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796401364;
	b=tirybA15p4OPpoq3vWZ8cOY53vC/sLoa9ecQcw23UAWuwJPhW2PgmlagU4efkJmwdIVhgy
	K2OYcPXsRhmkEPbzHpqRjAYwyG9OBPixR3GAMRx7BTfVwRSElPGGTLM/bNZtVzoDaR1d4f
	1/J5vD025B/UOg+v8Acpmzaoel0/A8Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796401364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Syx8w9yEGZIA315JDzFVvlF+u0Q/Ypc5kWiYhDpCT0A=;
	b=BsUM0VFuQZiAYOuIKWSlFMBdhGeE0aDYzd40Oa19vzKLAXTQK22MWF18kiUKGui1HDOGc2
	blv+F3R5TO9fcI8ZRbfHPIanA5AGxa07FfZ+gBqAhQhhZGgNa7TmxgU+ktyMAj0kxFyvci
	7NwquzBjc9WvsII7rQhbZZGi2K3BYus=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=yebhX9VB;
	dkim=pass header.d=skku.edu header.s=naverworks header.b="JU0UHiy/";
	spf=pass (imf26.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.39 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401358;
	bh=RQLRAg+1CnDJNQ41HPrD2qw5ZXEKIGqkJRIqbwT2sXM=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yebhX9VBDkG+F6RXiNkN2m28AxsjoUmi9pOKmRDsQ+kzox5VlpB8Th2wkIRSTobvw
	 RsAJNmhyygDfdGzZ2qgk4cx4fS9MM/0eplKfjpQyuyQopOBmy82xkYIwSnqhpRrS+q
	 SkJ2JloMZcO5nsXTfAVOhn7VrO/FdbuVUHBKDPICu8b845MWf0MA9HppuSnfJWaLsQ
	 CT9f/EYWupkhwJA4eehYqRbl+wN9Qrq6IpjiiP3qcluQ9jrMdLJw+aStoLgp+SEkSv
	 FvFm+pfRl//Rn0Wz5bLrUqCNYnDMa8rJS2/tqPhBInHUe2P7iOEiKrj/QzSLIxsGFM
	 l06kGez6eSbWQ==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id aBbtuax2SrWWLIDpF2McQg
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 16:22:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401358; bh=RQLRAg+1CnDJNQ41HPrD2qw5ZXEKIGqkJRIqbwT2sXM=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=JU0UHiy/lCVFzBlYKq5M9tdcclEIjzsx/+XEC1N9yYXanaErgN4dFeSMdGktaSfSg
	 clzF6jPi3HhOLogRG4mX379M9NnS1q4bYSRGgRqCPkUAMTz7QguW1kZGZxjv29sPYV
	 LRnueUPvwZfTvKkO3TehInQcu/vTUCcfXvKXe2Bd4y8RFd7lgr2XVa/2XsFE5+4n6v
	 da3QLV+yAlhYcGHWaha85WfcfJhFGdBX4YHWSbj3eVvguNIhP272H0T0ItGxCb9WFU
	 WR6zJFHF3YEzq+DJIPSmKM6TRIxl6ZBey/9rxA2zjsQYOobzvyct4nEmamjUhihayV
	 FejymgbqwS3sQ==
X-Session-ID: 82eookqQQvOMPesXbQYgyQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:22:38 +0900
X-Works-Smtp-Source: grnrKqMlFqJZ+Hm/Fxv/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 82eookqQQvOMPesXbQYgyQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:22:38 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Quanmin Yan <yanquanmin1@huawei.com>, Aveline Noir <jm5905938@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 damon@lists.linux.dev, linux-mm@kvack.org
Subject: Re: [PATCH] mm/damon/paddr: calculate action walk endpoints once
In-Reply-To: <20261204152021.582244-1-sj@kernel.org>
References: <20261204152021.582244-1-sj@kernel.org>
Message-ID: <179640027330.1616248.9095567383034625177@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: 9zu3cw8d39medtnufphmxxubphpbsdbt
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AFBC8140003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796401363-818617
X-HE-Meta: U2FsdGVkX1/WPT5tAOUuIxl4zjeZB4f7UWHhV7E+OuqxvbbIKKUM70IFm2JnOGpD+I5vsDhChc6b1QJXBBJHW9MiuxKlxeAYblL1jn0Nq/u2fwhHNWnk263HoVYc4FCs0/D2ISRYUL/4xvTGIDkntGvsTOOsKKr7LklJ3atDkLRnSw+ZImwBbQnX4CbHBG+kL7yQN8HloyjK6gWdNFwrBIgUpSuN20MTKQhHCbDUlut58gELGmHDiYCJ7flyJ1c/hyJshKN2kmm99fDcenuelBKifAC1HDruvtZGOr4i10lmopnnzjYdM6MJIDcjjzOVuI0y1uXUQ5tBhXOeXit/CfUMh8yylYhebjNrsSsHRvD1NpO57Ldda88R5Su9xYHSjXV09ktZyJI1f4XOV0haTGfFyJHqFHcqxxlHJGqwVcMAE1IajGycgb4QV/B2O+hBGt6LxIbX1KHY2k0XQa/RkONqY3Fd5bbc3e9833SiYkD4AzO2DNj7sbkVwDd2kHstMMN3DXeXbyOiKa5MuMYk97vdR2qXRpdUQ0ym9DvZCHvKza9bZ/accs0aBXG64KiTB5Zcw4wF1TLyGKLvw8IVzHvqvFq90tYbLWP/fpiJMbYUmRcvf1hIHyPxNNR3dDKYwzVFIK7Bv8Xicir/aWc3uHiO1Dd7NbumxcaNBcg9KNEg+U04e38yF/6E2tg0wk+CgYHxUzTuvqVwJhHkXhLEmwoDmg5ODU6LI+8hz38BcbaT3plsenhnbyAeL5br1RQ5QqJy2br6i5iGTC+j5U61K4ckbunrupajNL3uYMr0YLZ8kG+uEBqvjM1+oPc7Me/YkEaP3yMbvCvCxFh/wr1OBCGlLSnzLkdQmpFngpkx6xMaOI8zTo/6JkzfFql/Ap3C2GzV9TSugYidfJ0KTjMkdB4eWRqdyTe0DMZjo7Dupt7vvmcZZnJ4+l5aFSY5+38RiH8TdmAfSmI9LCFy1c/
 LpHv0Xij
 nxnnqQcYYRvymQj9zKVWgP0w62RAbHAbDaKhk4tBx9BVWEWqcmhe6N82270V/N8yp6G3kem003obE23P7xOtBnbqH6Pm46zNdLy9EL+Kvgv3Kt08ceVwWMUKKPV80KUl10axoPuAS9bRAdI4Q6a3dBXFlXopbAM2KVeLFtbdk1afmO3iP0DLTP77i9JVTc767Q3g4VcXxxoiO8wFX2O1ZIPHxJyccZhp7Dcv88r7AFs3jUa8ETAzat9FcX+Glra0/+vpRZ6AnDqx4U0byMXHdEz+5DhSugPjUNP7stTirBHchEds35NbPvii9HcAP47B5cQalYbIbT2TWhrb1VN+W+fzq7pRhDijHsGW4VUVi/7IQ+kNOgEmcoDH7U29aJCRor6+yCDHwOLSHBQTP0ODFqtEyK4fQ5pnheXsH5WjvlBewMO5cHawGgwA/8NQiFPKjlrncUcS+01M7k82ezeT3K9VzgqGSUvaYi9MH4v5NerenfcYPN7gp8y3dgtrnNvQXyZqVFFy4lnYDF2FOv0bpEZvsZQ1PINzZ9z8U8rigkm3FJIbkXlGqwAU3gx1JG7FPpuxaMiaLBpHXr+TSn/NBut7k876dncPCRZntaAfr8AAIPjDwuoOxwC0RkcnxKtEIOeGfeipL1pMId3l+ctzq+jhWEdGzvEc0/RgAIzAQjW2YQ106gdyB/IKN1z71WyOXD8jt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

> I think this is better to be made together with fixes.  Please refer to my
> reply [1] on other thread for more details.
[...]
> [1] https://lore.kernel.org/20261204151755.582087-1-sj@kernel.org

Agreed.  As I replied on that thread, this change will be folded into v3
of the fix series, so this patch can be dropped.

Thanks,
Kyuwon

