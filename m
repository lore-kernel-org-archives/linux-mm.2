Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A7A2606A334
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 07:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=dILHfsCu
Received: by kanga.kvack.org (Postfix)
	id 441A26B05B1; Sun,  6 Dec 2026 02:18:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F2B36B05B2; Sun,  6 Dec 2026 02:18:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 307B06B05B3; Sun,  6 Dec 2026 02:18:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0D7CD6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:18:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7F55A1605C3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 07:18:58 +0000 (UTC)
X-FDA: 85512706356.09.AD70D63
Received: from out-2uec-a98.jellyfish.systems (out-2uec-a98.jellyfish.systems [63.250.43.98])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9A67E14000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 07:18:56 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=dILHfsCu;
	dmarc=pass (policy=none) header.from=tychen.cc;
	spf=pass (imf23.hostedemail.com: domain of hi@tychen.cc designates 63.250.43.98 as permitted sender) smtp.mailfrom=hi@tychen.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796541537;
	b=VemAXt5lRA+j+yqG35adXERVuNXCmPTNpiCHQ9qwCwcEo0qtc4+V3koa+eh9YtWn3EnCbb
	+1rPSOp50Xbq8SU/MuFKHpr66JCxMk7N9agOV/fu9oaUiAXLwSJLvg+I4Rd9SHaBzvGJgz
	iU5CHMPJ1yKt916S1y61ThK+mZYx1nY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796541537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=HnFDuV3v/yCYbrk2jyb8Fdam22f9rgzahiFNOY8npPM=;
	b=eIBt0AkF4WXejXninxvJwTGioNKFGdx2sxc1eNcyncbz4GyZFGJMj75lQLGj0eYb3IMQzE
	EcBoyuBlnTKE58FcQlK3ZuC2dVdyocA11ZWGSaMbWTzpsRqgTm6lPz5h3pKg29+27QwFj9
	h9ox9vY2XOZz6wxz5VjAHLp3MfNVNgU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=dILHfsCu;
	dmarc=pass (policy=none) header.from=tychen.cc;
	spf=pass (imf23.hostedemail.com: domain of hi@tychen.cc designates 63.250.43.98 as permitted sender) smtp.mailfrom=hi@tychen.cc
Received: from fedora (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jhxRT01d1z2x98;
	Sun, 06 Dec 2026 07:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1796541526;
	bh=HnFDuV3v/yCYbrk2jyb8Fdam22f9rgzahiFNOY8npPM=;
	h=From:To:Cc:Subject:Date:From;
	b=dILHfsCuh+0Ewdxf2C18bHHcBTHQy9wCHOF8lI612D/09ozyGd6e6XWsjhulhA20P
	 ZhkxHn7m1SQRpEZEl8ScCNkVJwQyvsUS5JTLRYhJs+/dmAo4iB0PJgRw+e0PodN7c0
	 B9zmBlHZwct2vh4gGkzlut077fmdGwBB2/gn8EKXI0dRyx4otbCtbJpBPiKZW3UyWN
	 Lck3Pa3NLIdztBMtBaQdrlbdOJbWRRHW94eH+LSMH/Hz+8Jm0kwWqOe+K+XrS7rdnD
	 XOjw89X6xaRSxP3QY94amUXLnzUUVqnCgrOXbZgbs+hrSYy0jiCCkIK1CatpBnCgg1
	 24XY3k+idWjsQ==
From: Tianyi Chen <hi@tychen.cc>
To: linux-mm@kvack.org
Cc: David Hildenbrand <david@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>
Subject: mm/rmap: reclaim of partially mlocked file folios
Date: Sun,  6 Dec 2026 16:18:34 +0900
Message-ID: <20261206071834.20203-1-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ieb39f8xmhsjyua8buzqt7wbgo5n3n3w
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9A67E14000C
X-HE-Tag: 1796541536-394401
X-HE-Meta: U2FsdGVkX1+W6bef8lg52Klg/JftiIO96ZpUO+96bLxDPgOK1IJBReoBRoYwkjk/kAI9PetVQON9W2ryoz8MDxzq8uCHnc+aTeUw12Eb1tS9UXldlwOTieqgJZLNqXWo86ogH2OEEFiAZC14r/Om0JG65CRol3HJazFDoQxSIzEYXXVSVfnHscJLnkkUE5yx/cmECM8+rm8j4M81YBtzgD7wMMJEIl4V9Hv8ex9u+W/rDnuTtJ09X0txY6xemeEU5DBK0mDal9Tdm0EvpMWHS/N0BlJ2K9Uf1je7qZ0Gg057HriB/mw+pwJtA1+A9XSe4JCzoPywj6tiJtZ4vqej01NEt806gjibxqUFBvmohJCpu8+z3EIdCITv6mioNHIJXo7J62H+xNanVZfpf9UiyTfvog+t+fKhaW1Qo7P/0RPm4xtz6s6+LLyB5hCiuXn8irxtWNihIg/QpVVON2GILEP3CpnUIGdb2FD6K9+dkDUIPy7QB7XkIes7ZK+QQAYROjH+/mWXp6AM3VfxEPStSSoqRnwT1pyIC1ZfsyPF7AixMmwvN3yIv7ie6gsFj/+onwHsKhNvXkjfSUWM7zzWr7mFg+r0RXpnE/NvOZ2/3dbEk743DNu1ngId7bF8KDpR8X6429fjEgEZj0VCqRROat8G6T7y0ABol37sxBLDygkPEbezDulkR31uVfOlMRB5byJQG+zOkbe80YdJE3TfLiVjuwxeLW2SqsBS3yEI0u1zdvPVY9ZXpFTXbf+hWQBBM6S/bqbINjxTU+/q1kWrO6xepcBDm5qaMINgEmoxN28EaP2OOQM287TYVYh6XFeeF24Xx+/wR+LsGzAn7mRoFkv41hd63+tzj/xTrLozO2wu+WyZZSW9lbZEFP9dbM3c0RJiY5kwwy38DqgKyCJqwB6JWZdxdOCzHQZskbzy315xhSFKDDldVeakEDorxWzgfmU11EkZ4DFqPQAYJuy
 6ryo7IEf
 /USmbG63m1yd94grKpC0Q69MbTCIPjwn1TfX7uf93DZ3amRvF//f6l8L3etS9wB5AXiIUfvp9uwc9rm2f1xB0jE+1IfmprU6zTkBfq34ATU/8E1UdxI4ws/pP7iiHbOR05P1Rg8G0L/mNcItFIy0/juWTx15PAvM3ggaFGllJlFh/Z8RpUQVf5lfc0qer4Wv6Ltfm8VCVirtp/vs831ZQZ3Lg+ytefHI8b45nuC5hDylO+UkXpZxSv6D3etpDIjys7W5WelDWad1oOxRKPT/g4rxBNue4PLuKIu3isrZv/w/5iR/7nBkrp+YkEWVRHxIVMJ/XtSrzgxjGNchsCKo6qgBzgnk05NmJ5H/fh6SADgaoRyaawV+LBELl2rSeNX3jEept9xJ9ONTOnI2SGMYUYl+0aoj65TmdyB2Qov9GmCtviaf2uQgsCW2gRo5/uRMdMSmS4iBeb0g7aAFIeD1eqWSTM5w+4A2Q+Kq05dnxEQfvpO7kE/PUSPBOtmDw8+A3kcTXRnHROiGdGryckmBBLXhJ0QOGeaBhg0gfEOEUZ+kRd9irWmmo47s/OpwxiXmPzzI0BDtF0fn/7PUEucmTqpkQSaOvOtHgwMXS16AUQpvoV62E3R7QROaZotCjITO/YmeN3XV68mPKEmVHwIvFOart/Wztk3PViRPH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On XFS (19cc08c1a6a6), my mlock() range ended 4 KiB short of a
256 KiB folio boundary. That last, unlocked page stayed resident
through three MGLRU reclaim passes. Without mlock, the first pass
evicted the whole file.

The comment in __folio_add_file_rmap() says reclaim can split the
folio and free the unlocked part. Should we clarify that regular
file folios can stay intact here?

Thanks,
Tianyi

