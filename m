Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7DFD606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WflK7odn
Received: by kanga.kvack.org (Postfix)
	id B2AB26B00EF; Sat,  2 Jan 2027 06:37:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B022B6B05B1; Sat,  2 Jan 2027 06:37:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A2B96B05B2; Sat,  2 Jan 2027 06:37:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26A256B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:37:02 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 825271404DA
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:01 +0000 (UTC)
X-FDA: 85611334242.26.D8F7CCC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6BACE40005
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WflK7odn;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf27.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798889819;
	b=XAI0OrdptrpHKMx7fvchw/XCmmlg7Obcipw0JI9PvlCU6MpIv0eHGLzV8cbNnAZSP2Uajx
	i3KOuNAFw2qgjdeFhYIcDRUJfcxy80w55qP+197y8zxnACViCh/8x7V8v170qpZvCI2Hu/
	eScpGGKkGzWJy6UlZTCbRKe3KwUC6eg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798889819;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hpgRgwEG/9ycSGq8oDL3y3pc8HKS8p05RJvch3/4a70=;
	b=E9gy/f164wY0mL23+sk4i5ZULw3Sy+hj9PMs5bV4BDYwJZDCPfPIvykeiZk0BjcFlIbnAc
	cw/OqoV4vcMHHSiZne59960p0wmUomTflTf60HyidzKBw2HEGUzy6y89lrk3l62n65l5GJ
	R1i6ySDsGtyAF1Cgn1Zw/du05cOECjY=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WflK7odn;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf27.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C901560A03;
	Sat,  2 Jan 2027 11:36:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798889818;
	b=IROFLyZyiBvph25izQUF/rpjiKssadDqrVFL7Lro5iasVGtt77p1UBLBn4dw6ejAh58z
	 0/rjXLEVXORIyuQkPld1p7QpZotOgHqtdOHtXMow+KRUm4od23gqKcbHSmpKhWKzFy5RA
	 bnlT71tdf+P1FjKAcExlG4ZgbOZ5sdKKNhZZDlYmRb3Yqmqox7OHDbwvr0I2jLUUdrEuu
	 Xg+UR8yOzqzpCd9OeDtAWRLnBXXcQfu2FSsP3ONrQkwOzBz7DECZPpcpAIkPxKtRRT7+E
	 tYNsFSYr0H+5fUYk0VZ934kc2h2/3CVUCtJN8r5OnjBYJrbC0WwyIaOJIxsdNjoUVfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889818;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hpgRgwEG/9ycSGq8oDL3y3pc8HKS8p05RJvch3/4a70=;
	b=qo9vnkKBsRijjdkpOPSMnJRt5DzN8kK0eMyNujj8fkDojplAy5wnKRcGhag8T6wasPFi
	 44mjjrc0sMyFptUOLG1EFtTuAVCJt9neBreiW/woz6Y+AWdj+RWEigvSTH1eh+FiS3Vdy
	 heT0RBXjK9fyRZkq3EmRk/7ErDxcZNnRhQacQURXPimQy7We9LnKjmT4ue+aDfhsStwAA
	 1ZReqhV3PnEDTrDDW4ybRY7QAY0Y5+XRx+n60udEUJ0BpT3CP/OLRYV8Yrd07mXrZ+JMF
	 SV4jDC7HVWXGAjAaFCJJASWi6bzmYQuoPaLNZqQfsbyp/OZ+G5VhO4wH2FGMkGH0UiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BBF11F000C4;
	Sat,  2 Jan 2027 11:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889818;
	bh=hpgRgwEG/9ycSGq8oDL3y3pc8HKS8p05RJvch3/4a70=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WflK7odnvxNVj7Qj7g4m117RZE3IoqslHyWHBODAkvT+r4b2O5VLEJqa599hyyBtc
	 ALBYK29Q0Jwotjk/7/pvVFcd/aXpX+IfPlqJFEKiYz8DroPYVgqgLgeuZ/qOwXJ9HC
	 SWzAs68TMMfwXZAXqiIPLYY/QMl6hCSeIS6xVKeuhzpjXhSf/U+sZsR9ZQYUfW/bok
	 Mrj7GZoshdjVEf2bsySi6mGdMSt5t3L2T+DMGk8cAUbLeVLdzKwemZTjyXA6qr/Blf
	 sF34lJ03nT9PYIRD+w5TDmxnuNmX6wfXiFPQqj28dpC048GY50cZQIPorYAi9szxtm
	 CTrYa0ytSE/Ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 535775954F;
	Sat,  2 Jan 2027 11:36:57 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Subject: [PATCH RESEND 0/4] tools/mm/page_owner_sort: fix memory handling
 bugs
Date: Sat, 02 Jan 2027 14:36:56 +0300
Message-Id: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFjhOGsC/yWMOw7CQAwFrxK5xtJ6QYlETVoKKBFFErxgit3ID
 h8pyt0xUM48zZvBWIUNttUMyk8xKdmBVhUMty5fGeXiDDHEJlCI2G9w7FyXV2ZFKzphkjcbEqe
 GUk1rqiN4Pir/Bq9PcGiP7X4H57+3R3/nYfr+wrJ8ALksy4+EAAAA
X-Change-ID: 20270102-b4-page-owner-sort-fixes-1ef71f613162
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
 david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
 ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
 audra@redhat.com, caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, 
 Emir Faruk Topal <topalemirfaruk1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798889817; l=1354;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=5jUDTqM8TRJKlD2+jUR87AfGgV9whACchmStSmdnV1E=;
 b=0Ks+kSSxUijc/2VbKsJTjHNWLOrtv62MNgPccVgChPtBKyvGCtyn3wwiJuq/VU+MkVq0PdPTd
 4YA/BaM9zI6CyPxWYE3WbwVxfYq8YXNDAdIkG9UD44HY7YvObFF8qyG
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
X-Stat-Signature: 6ho3g7si9zwebkp9jmtj5s6u17kwcsxg
X-Rspam-User:
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6BACE40005
X-Rspamd-Server: rspam01
X-HE-Tag: 1798889819-917133
X-HE-Meta: U2FsdGVkX18B0kzGjcmp2gSSTzweirllBbqAzyYzxbvf1PFjLmBTQy+FffAnTYb2+if3xoUtGkBtSi63Ibn0tL0/Se1KGFvU2XzEBZ3Vkh6bbAlbvopVS6z1DfIH67KxwDMs9hSvWiCzjVYuh5dcMTQU8NgY6bLBxfvHNN7O+J+/g2PV5rMCoNsyzcJi7AY/6j/nMCHWrvsuIGIlYOvX8YzXJ9Ld4Y83WTGbv+Oyk3sT7uSVNNTsVn0Ht6th1QhBPZuLOERDSyZNDzJTgO7zK7ul9qYN/lzXwBY/QI0RtZrIz21REjEE4PcF+mPqsXe4whI3Ep9z+aQffHf2opM9XX8VS7/gj6VIYw4+tZA+4VLwEk/B5vij7e3+GVUWGs+tQzTrkA9JryI1dBQRiuN2BFKuow/8NUwRDrP6ep57NcWhGW4Vud4tnizZSMO4L9uHBByR6hhFlSJeFoedz7ZChQKeSVDMrqXc45AdXjY1vk3OalKL5+totIiFMInjfKeEazP55B34Hu3BIQcmhIopX3tJJg1DPGa4axiV37vVe5ejy/9ESOEFk28R/X8QDavKLCHfyIOJej1yoebzr0C0WCXS0UnVBppU8moZfyomoD7wpb0lL+A0EePcK9/KRGU8VLin2qIzF2jAVey+tHiSaHHtljkBF652ogV6Ob+hzh9Q6i9KMcTIufn4kr0q7k/oBkNFYDmsgm1LbKLTJJQv9/t7Rr5Ycq+DzgGBnD9aHBpNOSw8bbjG4pNIJlPkz0i3Ks65cRlxor7R7fQnn3nMpigZKS31Oo4nSIVtcZRG9dJ1H9Z6hugqjRGnm5pnQjnSYX+SfRlIP617geBCaTEQdkpjlxPKfJRU1FaCZmUkGbHaKm8AbMSn3Bd1IKDiJzChy9GIm3iNGuiy2BKQNVpCMCAVJM9nIwXb70qFR/5jFIjCXNkSBq3I0OkuQfOIGM7VhOYfXGgPx+7ov7rTd1/
 giXdEO+r
 ZjAHVTyo5ZLuDyZDTg/D/M3pmW1kVARLh1qS+HQhbF0agna6RBAnUOu7spZjNYw2G4Bf4IJduEFQ+1cwuxNF303nRtI+idZoKojMcPg9iHN9rcEEumx/U60g0nZRK4IqlNu6H5IjbYGa73kqVtklshc6830SBVotuptFn3AuS0BwZ3ky+XUUqsru6vOp/dFMebgUht+NsNZvf3BKPrIJInSyyTZkf2O5hBxbHIKNTvCgCeVuiJM3TD7ta4XIXBJTydtFMT+G1vTdJ7MdKOgeF6rewZ3VUnaYcfzllG0kYUZ5vXYSbgletPcLrffab/58V/x7lKF2v0gj2eguxf/Rb42f8kX+zVdQpufpTu71YZQ11XRnsp9545hfG72zXCkiXVsrY4N90njkIrw87Tz/pA/ijjxRfhfDurHRs/JsO9lzbwQY+noWvfpt3EETthlIo/1cebZ1TJeJnCIU8m75TbgUZpdea83vHVhN+zmYXvBRN71fbqZOAbT50sWMQUn/lolPgOZ7V1jpoXUOmLO4OHysM8JERTcM0bjq8phi+qSRYRoCruQJG1vXb4fPuePm/rcVg94346njY41u5o96HY1TNye5uxbep2m/sMO3J6FbJ2a9rrtoZieb++x0inFrJGlA/2kd56lgr0y29AQah5uaqHxM1zUZffy26q7bt2/EHmNcwSNtvoRr7Go5uHVXQX3I1ox+UG44AgleOVU1iQlIoe0TLAwQnGztexobbz3eLMQVZzmm3UqSYsgfgNeDLC5qN4vYJy0p9LuwmL64Q9fGmTPsncs814LTNdKU0IokGbB780A3Vus50HHuw5KZlwVLQe/aTiOsvKZamKiVQ97zMLVqS1ZAgnOm1AddsRySxBhQhg6rGB3Qn2rFoiL7SEj2godX57nAZf/rjYfygD64qoiozuXbnVQQevkSxwiybIyWqPDrFWbMOItP759q9R0WjN/x7a3bZVIjByVOnBXYdPd7n
 qALA43PD
 DlNDayZ4/M5oERzFePAq7FqwIbFVWzWYtXrVkU+GZxgAfPUtTslBfDTRD8jvi4dCOUf2O3GoyFDRO2G2uxABtngjw2rPFF+dcqJkTHZ30lU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains four fixes for tools/mm/page_owner_sort.c found
with AddressSanitizer: an out-of-bounds read of non-terminated record
text, an overlapping copy when stripping timestamps, a read before the
start of a record in get_allocator(), and the use of stale or
uninitialized data from ext_buf.

I am resending these patches as plain text because my mail client
damaged the whitespace in the previous posting, which made the patches
impossible to apply. The code is unchanged. Please disregard the
previous posting.

Previous posting:
https://lore.kernel.org/all/CAPRA58a1AfmwBwGMWMVSaa1bG+EzUx_QgifXTMgOuK=mJEf-JQ@mail.gmail.com/

Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
Emir Faruk Topal (4):
      tools/mm/page_owner_sort: NUL-terminate record text before remove_pattern()
      tools/mm/page_owner_sort: use memmove() to strip the timestamp
      tools/mm/page_owner_sort: avoid reading before the record in get_allocator()
      tools/mm/page_owner_sort: reset the PFN line before reading each record

 tools/mm/page_owner_sort.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-b4-page-owner-sort-fixes-1ef71f613162

Best regards,
--  
Emir Faruk Topal <topalemirfaruk1@gmail.com>



