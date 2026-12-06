Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E975606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eosx1y7A
Received: by kanga.kvack.org (Postfix)
	id 98B7D6B05BC; Sun,  6 Dec 2026 13:17:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93D2A6B05BD; Sun,  6 Dec 2026 13:17:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 852826B05BE; Sun,  6 Dec 2026 13:17:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1DEF56B05BC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:17:21 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 996FC1C41FA
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:17:20 +0000 (UTC)
X-FDA: 85514365440.03.EA6C533
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id CE79C80010
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:17:17 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eosx1y7A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796581037;
	b=RXcii8Ls/fQyyxF5qJBbr3rziwc4X5hOfGxQday8wBLL/jxyOt1uawtvphcMvUc5J4CUuE
	JydoPaGR6lkwIop1yPO0joEvaPLv2031RQu8kYk3N4NsfNeIdZojjFgHfA748CrEe8tkqe
	9j/69lVyQU0AKHdtjnszBrYasxKaFGg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796581037;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x2McCRJghAYwYLwdBk/VyFyRpElt1e+778wlYKTsMUc=;
	b=GL4+9Je5zo66TFRv5YsmOKEI2z84KUOu1V1VdVVQLRWeOa9V8wAcxAgjyr739eEIiDYesE
	jSG5D9oqKK9srkTxihDhqSfShpvlt5HF0RN5GqHkFjHZpNW2Lfzhq/mrRuPXViAz6Hjqga
	/MVA4vdIxhBohk/Jc84ue9ZPoE4oT9A=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eosx1y7A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6238760D0E;
	Sun,  6 Dec 2026 18:17:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79F71F0092B;
	Sun,  6 Dec 2026 18:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796581037;
	bh=x2McCRJghAYwYLwdBk/VyFyRpElt1e+778wlYKTsMUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eosx1y7AZpRGCgMP37/j81mHvMF+aAWgXQuUUpFxziur7hhVGaQvoFO4pO5FZaDeh
	 IfniIjVshA2YfW4olhlCmxggrx3b6EEQO7G58GRaBC0l/A2amDs4m4/b6uv89vGqwq
	 EtG3o26LkplQe+D3+YTzarzcAMITMPBG5kwR9NY5q3URrh3NjJWp++BeoDcMBMZBjj
	 QKPCZqEzybjflB+TfnES6yoXk6JgCji/NZ/hiNDmLJvrn24iJFyRxbX4SJMMy2IeTR
	 u30SVsoPiYRDojxlpKwJehXjEHgXFZ0uNS6wDpNz36VMnBO0CN7ltzCRJltu8a/TgO
	 cTGSo72fhnQGw==
Message-ID: <sashiko-outbox-252695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] selftests/damon/sysfs.sh: fix typos in test
 messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>, "Aveline Noir" <jm5905938@gmail.com>, "Enze
 Li" <lienze@kylinos.cn>, "Lian Wang" <lianux.mm@gmail.com>, "Shuah Khan" <shuah@kernel.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261206181216.85373-3-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
 <20261206181216.85373-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:17:16 +0000
X-Stat-Signature: gxp9k5w3g6wagh1mqpwiiehhjpi9ekmi
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CE79C80010
X-HE-Tag: 1796581037-96087
X-HE-Meta: U2FsdGVkX1/o+opixsRj9MqkJdO3K8mFeOgW6k20q5rmAoDlC1EFINPtT+wNUyMnHDUHEKhY+M9QkIUA9DN2bUn0ai1HJCDNZSwtcTdFl1zp6DSmgdOvBwU8aCRXBmr/AzEiONWdd6wyBGpv3RGl1RmIBgojbPGsoTDyvcVDqnc6/VjkTGEdfOnqdKPuImyO6nEPchp0R/gKhSsPFVXVscHJ3uCR0tGFY8NeV+KrAph1yt+XfR5kTjf/FrKcZkR/6GMjL5JxQbt6xkdQirXUMYksGBoNFEJtcfwmkbpqQw9cbe8SACVJn9WEOTs9FJ9DP8xa/A2YOL6EOh2PbZKyEQWjjuJ+AHDyyHWaooGSzFRFYVR4F0p2E5TPY13javqAPwOnhPzn1BeTPWXRg1F1i7LIYoPQmdL+Go4ol3lXStYfTy01+FHYHNm9RIm0Nyq/PBKx34/Q2BD0Vi7CzEizpt03nuMSNmqy7okATag/0u6whrPtV1yN1V2wbsV9nFA8U7NPlb5hqWwKfxDiYoO7Nzd+dKYpzJ8iKd//hgKIVSZtCZuh4yZnQzoUFqQoOHqIiLB2LqyhpRYZ/+FdBN0816oxRAo2Dsnva5a0o6jevSG4/fuon/PBEZiupwz6G0TXyuTpKScVl1LKSWzU2lBnNQcgGooss4NA49+uNzLdJj02mhWt5RWXs6fbscvtTUQYvvbUyAPIrtbO+jz/czxTdQRFYxkgsQAf9TrfzyyopaCT22qaGHIrOcF2GVBb+yBinmgEyZsHwPltHKpeS4jzkBuefBW5Qf/mFtd8KEtKifsrPnQBosvvIKqJyFBUPvPECzEwJCxnj30YKZRhUrP1VRqfREaVq1JVprttHGTMBoQ1xRtnBDdsKnnbRX/h4dtxYGotkClWs1K0Lk3Bguvzhnjv4WGNiUK9S1GgFxLshpHenOiAvVZJiXQUDtXwYTeVG/Ak9IuIqV4sxAd7A+l
 YqKMLeNp
 oifTUyBzNXj2HMRrmg6LLTFpl2/9rANqKvhszwO4MTJsWWPSsPAqRarUjvOMsBxxXKZbXqpC0zC1/Xbvt35x9ivfgsY89RUpnTQ4gKorNx442awY7zCOKI8q7Nbxi7A0Q1ydUr0/PdRpnFp++pVIfASnRNpntGGxm1eRvwNy9XrUbH62mnutHduSUcDXSowtrbtA+lcqukqPrYTa/+mxNnodrzrQpVewEwdEYH3L9/ikNTzhKNINlvjHZbMhooj1Wfp2LCfMk0cLBOrRqYtZesJyEhCm7vh3h+3QPsStMQq5AZ/9efZ+B4/kDGYCrDAQ3DmrgNZFzhhTCyyhBynGKgSJC6Eb4YrxEwUnHiZUzG7eGXHk4+5veyMIkV7VMs7aawS5c0HP12qkcOIs5DmC0OO1WpQ8TFIpL7cnlJdHPY/aOY1vWtIpek6xI+//7Up8CMnV3W9LbfCzlYSRUWaUpVD7cD2pNxnPyIMou2h6egZQU6FP6ouxVWju6Gx+SqbulMaGYgtcmEl4HHsU5QIZOuixUOmqMPnuWTfgb5Yx6hKuD3a7AS3IhV94lGEHcvZoFPp5pMzzGbLeeoMJ8swakqSYd8Ki3Q4o0jkVs0010IR311BdYA9cjJsN5S2h0PZeJ2mcPXGsoH1/LmqSv1Z8uac9ILrs2yDKzL25pVcPme02ZLe0dro0LhrfSmwLMprvcl9VsEYmRoBVr2o5NVHMItLoJCO1THvhUWBrIPuwZKQshE+suboo3ZpKTh56AkFdpnUZ/nug5MvklfCNfflFpFmg52DXm1cRTjcLyzqIBxYl0ODr3kay9bi2k9aXr8QME3RIoDV/MU1Z7e1l+/4Ja1EEXi/BjDNeEBa2eyYYo5fH5/hA7jo6n8MgeAvyeffQ0lBhkjSAAPxk0WKHER6K3cUQwk240UhceXnz61UC0W647l/qJcrlM1E7JuuYt9zRT1GOR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/damon: Fixes tag cites stale pre-rebase commit
  e6e80ed3a810
--

commit df089b772a82c397d77d92375a4b52d26b27f816
Author: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

> selftests/damon/sysfs.sh: fix typos in test messages
>
> Fix typos in the DAMON sysfs selftest failure messages:
>
>   "invlid"   -> "invalid"
>   "uinvalid" -> "invalid"
>
> These strings are only printed when a test fails, but they are
> user-visible, and the same function already uses "invalid input"
> for the producer_state test.
>
> No functional change.
>
> Fixes: e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: SJ Park <sj@kernel.org>
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
The Fixes tag cites e6e80ed3a810 ("selftests/damon/sysfs.sh: add basic
tests for admin/reports/"), a pre-rebase mm-new commit not in this branch's
ancestry.  In the current history, test_producer() was introduced by
d04ac264f0fb ("selftests/damon/sysfs.sh: add basic tests for admin/reports/=
").

Should the tag be updated to:

  Fixes: d04ac264f0fb ("selftests/damon/sysfs.sh: add basic tests for admin=
/reports/")

or dropped if this patch is meant to be folded into that mm-new commit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206181216.8537=
3-1-sj@kernel.org?part=3D2

