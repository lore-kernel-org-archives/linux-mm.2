Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EB90606A684
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVtk234z
Received: by kanga.kvack.org (Postfix)
	id 7E1E66B05BA; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 792986B05BB; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 682866B05BE; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 295776B05BB
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:45:32 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A899514034B
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:31 +0000 (UTC)
X-FDA: 85611355662.13.2E9D333
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8973240005
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:45:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVtk234z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798890329;
	b=aKHVMmoMdeQgKPhmFb4gpzi/x0SrI3LenPAUpiZgBQf9Ej/UqeOo3LJi1uk3NV2ZGqXzCO
	A4UmG9++nvGfXuAskX1zeZXg3s21T2IJaqkdCYYT5awlUcGlTfgi90aQU7jlUkV1AWLqcw
	ahfY/O9yA8Tkk+0P3rs+wb6w+wHG1/w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798890329;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vQ0QHWQhqQi2DwrY9n5Os831ntGIPqrRgUl/wV6aHN0=;
	b=CUPvC35ouVOlKJP/IuOUgxAJ/v07D4THDmHKpRYDrotOCQrGxigRtkX+UG05PVEbxuwRmT
	SBEDbbq8nWup5KpguWdSLh+C/AIUrlosmNUX8Mzku01sWgsdL04N6gUmsYh8snCOietjlF
	sTyP9Dt+ltLE9Xh+RnnFcMGIAxMiSkQ=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AVtk234z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF6E4443D2;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798890328;
	b=NJJuoVuqCk+/zRYTHgYHIlkxiNnFn1sWhibujxOeUY4YG4uLjN5RFUNoAPIEs5KAxiI4
	 4O8lnao3hH/lVHXbDxZQ8wUOwUj5KWnNcJtENHbF/AJOFeytc5SUhr7yVja+yMbPqeICy
	 wteUyT4rT9Rvsvm95MRQ+bd7NZWsSyhiBQGm0AGPyx1optXtfaA6mU8hpC0mBEXGFkcBI
	 9PoJzCRRiIn2SJLVttWcuHsEYqCRSQCqprcT+Q84vKPZ2kR4gMW3+6gbVRE7sbTSQJGZW
	 +sLUD/R3FcvuXGcTdc2MBEcEJBPWKlLskhykvmroC/Sc0nt34VZvP5zsq2xG2k93nTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798890328;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vQ0QHWQhqQi2DwrY9n5Os831ntGIPqrRgUl/wV6aHN0=;
	b=nAaZgEQVNeVAZC8r0o2aljCHMrQ4vHoNf0H/bGGt+aAKbzrt8BLEp7ZTWxyLiwk5wlIv
	 /wRbpCdwu+XLhq6yuQ8YFpHJCR+5oJptxRrzJHiYxf56kWJVGV/p8ZxyzAZDenbBp3l0b
	 2C9W9kgtUgpne2Lcoz4cQ7hsBBHfslvni19rsgWcjtqa5ZUxXxpZ1FzPNzG1HwTU8quTQ
	 7xB/ZSLAInXN7E18FOO45B0BLcOiaaMkHiol4U7XGG+ZsGmzB6I8ld67Z9uaQJ2x1WdiK
	 Esc7NJmgviMYUhulsBqRDsvIuLnS1XgfNSO/YRg/ByDBDcvMcCUIyTVe9C/kXjAZifQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 377081F000E6;
	Sat,  2 Jan 2027 11:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890328;
	bh=vQ0QHWQhqQi2DwrY9n5Os831ntGIPqrRgUl/wV6aHN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AVtk234zzY7ITg565MHgKNAcVyzx0f43LfytVsAKbLnEoCaNL6X/r2aXGWpt7zHGi
	 hrYudsUbQoGS6jUK4q+eiez/6gE017HD2XD6GQNeLSr+l+lyH+CsD4tSDvqq+43zBF
	 9wrofnVuLFj8KWiO/uf5nB943cukXOVVNLU6CDQz+Kh0KlJQLLXxqFqaFBBhME5xgk
	 pBHizNnYSXOjMKxUNxSTGPZUd/5hkxO7nVKTdNO+CgfbC8v37/PeyAhjWl9afDbhbK
	 HdvQu6aKEGR7XX1ZyMO9hg6fzO8LX2XSKRvUYej2LUFeERXjm48pxOFH3Im8MAZBUG
	 H0bIf6PuvHH6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C20395956C;
	Sat,  2 Jan 2027 11:45:27 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:45:28 +0300
Subject: [PATCH v2 2/4] tools/mm/page_owner_sort: use memmove() to strip
 the timestamp
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-b4-page-owner-sort-fixes-v2-2-98ae62354c64@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v2-0-98ae62354c64@gmail.com>
To: vbabka@kernel.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
 david@kernel.org
Cc: caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, audra@redhat.com, 
 topalemirfaruk1@gmail.com, ziy@nvidia.com, surenb@google.com, 
 mhocko@suse.com, brendan.jackman@linux.dev, liam@infradead.org, 
 rppt@kernel.org, aquini@redhat.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798890327; l=1402;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=6wGtqVeJH+KTxm/OQptx4z4hRN/H/GGgf4rLWq9BmEM=;
 b=jHfFRfXA0ZFrdJ9G54h1o+y3nYv6ABglycPSj5A3iLoyB9eNRZoxglXpb9BoSgAPyKP+niuTm
 zXUwe3GdDw7Cdp25qlLt5ueud8sPBNtQc8YSV4ac6J45yHxTFcOoLzb
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: oafykh9gucg1ubmiooo857wpzpxdy7n3
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8973240005
X-HE-Tag: 1798890329-727552
X-HE-Meta: U2FsdGVkX1+XK9/Tn4FFSfo5NG2VTE7n9c+M2glslbQaWTwIqbNhN0OGMhnE+C458CWaRyBXt5JmW8TuMTGROEICGzZvrf9n8JGUE4GNLcmPO3cXHFguL9SwwNzE7ZKRbp7yd+hhAsDzFmGeTcbcvCsHBDBJpCrZo9nV/cVBcH0bwa1XaXbHLRAl34zbgACO3jPKurmRYhu3/LlsVbhAjKhkWNJr8BLYfXkZSPseSShLhPTaZaMdHWsNCQ7Y9U5FLIJzufIwICqGk13iC2ccKHFBjEYx+8naAqjmwOV1z/7MFbdGds2twYL6uIJgbDwifWyW7poNbUP0R8gIWAVvatolAMz2/WIr70F7FqQiQEqVjOiFR4FMo3beqezkitYYGwIFpbR38Rb9vSOnokVkeZqs9Sq1j79qzvG7uhvxFZxnqNRM/bwvMrlefv+sY9YT3tcfesG3kbVeJBFJvM4P2ah99Jm0ehGjUJPO1TXiAoqOolCo7u2lzcAMYl3qPGQmBnX4+isaAZ2rHO18eqMF7zxWP4nToBjPo5+E7TgApSzqAmDinpRACRhdkl35+NDnqfwAdeR0BBmKGxZxLDs1NILUo3dU19JrPQ5zAd0C7kQcr++g/QVqlXBy1kzZZaUq2VKM1krkhzy9Rj5aXqCeBq88OgpZ762DQOikD0YjQABFD9t3C+7zgcbcHpvjqTbUDAnq9Qn7lNL3k6M7QyfjOdH5oDbwqpBzsv6wi/bVjYxdKSFG4nt483wq28QgKH6hafVjdPqzrT84MzV1SvvMuHWKsRvZUF2qD3WU+ryE9jba27tAEs02rJcmNvUhKyqebVYX4I/zgFJPDyR1E4kvK0oYisdTf9oEfZwz4y2imONRDkjK0RtISci/Sp+J8NyEaBhSCbneXA2mJOnRcFysGYFMYmsTeOoYI2qazPalLJdIAD5dPgSkoGlHt6h0mZjhj7QiJnb0kWx0R8jclFv
 YQEWD2+I
 tLLc+/ACO5tc2aTBtdHi1CCi+NC0JjDMQm3jI7b9e+aljka8ohprOA8bbSiQdIXZ1UeLrA2ArOubB1ObzW7sWMMehQe6la3nPoq1QJdlDlMPIkZALwAFaZIs610G23vjgH4XCkCm/gGnCSfWawhszsefywlWyQXRhcVVkW+JEkHwEuOljVJn+eGD4HYhSs8PdaBcmvIl2wxX0wtpOrCd+H6pHSH3dRa0trOV9krLvHKiaAkeaKAACHF5TpQhQh/FgvZf/Pm/XyN1lSkH6ECIiyIXBUEYQrbksurtAaX95HEZ28CzOU6GPfGlr4A1V9TbAJaM+YYnoWkqEulVHxV9L1hZKQsD28vEtS1EbhEykFYO6JHibItlJm4f5ykUarBt4bjVHTg+Pj6dGORhfm3EKqlbKk0+nwvrw92jAnKFAYPt9oQgMHNnfcyOZkHgV7hAQ9pCKQDAHZD9y4ik7A2vmATmO/2MuuV89s01Us3r3BB+LBZ1TweRw7IQdl2zr41hFD4HXssJOHUWcRSTFQ3kRd47xV4F/f5zfxvD7HLJwxgUozSJQQvDweQ4hHGhyT24wnKSnSP7Ywz12ZvlSj5jD9tfmMM7VTueXzagpFJ8QE3bP7KKu77G3yuPf0XH+uaf8TtgiHpqT+mpX0mILKfGSI66RoSbbXsMaWbq98uRzGPQnDSO+w7ZT3Tfozx30paSvw+PUbjy+vR3/jGZLL0zjPKcIYHEkV1AxD7JIRkvs+troIx6M5H/2r++X1wfMU5ox/sJcF+lHYrWi2ibvvBtpnMi7Lb+hFsFk1tXtcEDJa326Zf7C7H4ttayhV8NWxpC5XxGZkU74AgVGm+O947vuJ9dV0N7A9ggeJoI8yD6bm0qSyc02LXPfQ5gZ/dO23VJu47nmy62znDxV646pAOveqxKwx+qBPdiL877anNGfpkHpbUIRorFy/sAhYw5Fs1GIWm2nLl4qz+xBcRskgoodbXqV6kqu
 3C8RCucB
 XkX+503URyRIEyzQ+afCcCYm6IwzqE6wdwSOKY2bQz72KTQTYMSapuh3xXbXzJ6TrM+QDVniNo5NPTCizqv97BUDXTihzuYfxjV+nnA1si08ff6bO0m+8VB9I4MiRJtI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <linuxgundem@protonmail.com>

remove_pattern() deletes the matched timestamp by copying the rest of
the record over it.  The source and destination overlap, so memcpy() is
undefined for this operation.

The overlap is hidden until the record is NUL-terminated before
remove_pattern() is called.  Once that is fixed, AddressSanitizer
reports it on ordinary input:

  ERROR: AddressSanitizer: memcpy-param-overlap: memory ranges
  [0x...19ab,0x...1a2d) and [0x...19b4, 0x...1a36) overlap
      #0 in memcpy
      #1 in remove_pattern tools/mm/page_owner_sort.c:255
      #2 in add_list tools/mm/page_owner_sort.c:598

Use memmove(), which is defined for overlapping regions.

Fixes: 63a150623a2b ("tools/mm: filter out timestamps for correct collation")
Signed-off-by: Emir Faruk Topal <linuxgundem@protonmail.com>
---
 tools/mm/page_owner_sort.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index ff64315d03..81ec8192ca 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -252,7 +252,7 @@ static int remove_pattern(regex_t *pattern, char *buf, int len)
 	if (err != 0 || pmatch[1].rm_so == -1)
 		return len;
 
-	memcpy(buf + pmatch[1].rm_so,
+	memmove(buf + pmatch[1].rm_so,
 		buf + pmatch[1].rm_eo, len - pmatch[1].rm_eo);
 
 	return len - (pmatch[1].rm_eo - pmatch[1].rm_so);

-- 
2.47.3



