Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 291E7606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:22:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id E7C9E6B00EF; Mon, 14 Dec 2026 03:22:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E53B46B05B1; Mon, 14 Dec 2026 03:22:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D68C76B05B4; Mon, 14 Dec 2026 03:22:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B0BC76B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:22:26 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2D0F9402D4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:22:26 +0000 (UTC)
X-FDA: 85541896692.12.E38CF1B
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7250C140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:22:23 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=none;
	spf=pass (imf23.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236544;
	b=Pc7sDH/rNYFfb+cB59EuZe3TVNo0Qy9Ok/0xRJzZ2d/hFSIuDp8BfcdDdRw9kiDqhYEzAt
	9ym0wXzqJatsdtFh7ruIjzsPiYpwLSbMQKbeaDPeF2RAvdu95KbYiD7nW/NK/9K1IouUVm
	EbE14jYkD5oKSbqa7rl8NUh63Oywyv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uSytIuqXyjfE7J2AVL2FVN+GcQv4fuZdC+cDbRyzRw0=;
	b=pxwo9WKogegXXJEvx73htPcS7NPwtjh6DQ5P6l7UVAqkQnzpdf5Ars5H3nm7tPfIiG+mTy
	gbxycwrqecn40lhXHlQyc7kkZP60cp3udAuNIUGEYymVRol+cdzsQdIY1Y24PrMpdnDANT
	+izCu4Jhr0+tFcciLo5AdKYeP3aNaRg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=none;
	spf=pass (imf23.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 77c6f102f79711f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e53bf522-0af0-4f8d-92ba-631ce5417169,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:e53bf522-0af0-4f8d-92ba-631ce5417169,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:9248b8742eaf89a2f40a9312aa8ebf42,BulkI
	D:261213010636U1ZA5HPQ,BulkQuantity:2,SF:17|19|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1
	,File:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:N
	O,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77c6f102f79711f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 931029242; Mon, 14 Dec 2026 16:22:14 +0800
Message-ID: <4cf65a09-5e3b-4082-89e4-06549436ac27@kylinos.cn>
Date: Mon, 14 Dec 2026 16:21:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261212170620.159667-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261212170620.159667-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7250C140006
X-Stat-Signature: xh44s1nmt6yddktmpdbtj84ro7y1cfh8
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797236543-106618
X-HE-Meta: U2FsdGVkX19FTWOQImI6LkKLNGF28nB/1S6/0Z5pmhLzlQJFzi6RLNMj1vpE07yIf4QpxIB9arE5XTnwEfzpBO8Fqd+WEOcg2lHhBVd4g00/1psFYORN4I4yn+xGFT4QsgqapbIc6bxylu+7OTVaxgrYUiV+I+EW+J+OYSo85ZOgtuMz7C2KhQQgkYh8T+tuzlD3yElo7XS3qd3Gg6Cb9zBsiMCckA9PZZaH9PZtQlzvsQfJUpP7Cr8gF1pKTpTM1YiZTp3dJE06LYMoR2iiUGnd29ohYN52PS9g9vFp00SEDDBgmqE9kUPY+nOezA5poHEb9CKIFpyQy98U/wXBr4LG1jUFdPdB587o47Xjv04m+F24+4ri2poiKWkFQIa3EjfQWXHJVuX1oO/76Lw0+fIZNVNmmr+IpTWXnrBKlApdRcF4/uAVnM6j0dhsJcIQQrg6PEC3jsUeNUOJu+draLf2r41W55zqdxR3JpfmKwfseC5myl0Fvyy97XtdO2aCCqABNJLT9rfHNU3a84My7MkHgb0cSl0P7mrwUDLCaiRhmzpsg7i461Fn2pj/2w91qOEKxLFeeK/6/UiDl1yWZijIRY7f63L9TbxNLECuTMnRk+Xe8aIgJmUXABiO6FysBAzudB9Pg72PX7jC0B6Y2DkbVToLX8JPiJCU4zScqbnCwoa/cRPzqRGvYaiZy6Thw0OqV6bZdOCKv8a6OKWoaHgtX9OcPfU3s/ucZ5xI2NN1M68aAyujd+qQealraH0rjOD7mX84R4D+jjODk2tP0tqOwntdtctlZrNCmXQbPC8kB2TStcWQK+YVE/1XKgZFRtclo7Dwkdaitq586pV45pDV04KoMzI+E9L5EliH5IRHDmQDVPAHez9QXYuT8wxp79b3nOXCaymYnuiEUu22W2LI7di5bLs9uEd2UUSGXpigIREVSbQCJxtDpiK43RsTcVFvpaZ6lMNVSSJNkOy
 ud0Xhaf3
 NBIwc9WW+TYu9PDvhDSsRp3EIKbPPOkpbXIZBW6pn8O2+EVShsn7oy9UjRAardBR/DIja3zQ95uxREMI74+di27sT2rnkrw5C27dAeOVgR62lcu3SzwqSuddmgbRNkSTYUQjW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Sat, Dec 12 2026 at 9:06:20 AM -0800, SJ Park wrote:
> Hello Enze,
> 
> On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:
[...]
> 
> Looks good overall but I left a few comments for minor things.  Please address
> those.
> 
[...]

Thank you for the review.  All comments are addressed in v2 [1],
including the ulong_max conversion and the Fixes tags.

[1] https://lore.kernel.org/all/20261214081531.501398-1-lienze@kylinos.cn/

Thanks,
Enze

