Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A405606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P31stlk+
Received: by kanga.kvack.org (Postfix)
	id CBD4A6B05C3; Mon, 14 Dec 2026 13:39:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C950F6B05C4; Mon, 14 Dec 2026 13:39:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAB156B05C5; Mon, 14 Dec 2026 13:39:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 985A56B05C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:12 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0DCB7140490
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:12 +0000 (UTC)
X-FDA: 85543450944.30.0C91437
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4FF0420011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:10 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P31stlk+;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273550;
	b=hoYJpRFMTFs9hv9tf9X857bjKhO0D++F4tg6LjJWG8Lzjmb4EUhJYVv4TdDo/nuOk4foXz
	qHo2ks5Id44ydMiaWnjmO/dKnBnmWWXsU1tl/j2LRfYJtuul9pE1flUayvoKKqOI9qOAMO
	5CUTiQx7sXy+Ax/iX2JLJl7dtn13iPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273550;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mObAVQ2Arny2yyGFw/X9jaLGbIFWRkJIx2FDFHdxNME=;
	b=QDYQcLiVdFLSWpS4jVxIUbMIHMdF3D34m03B5AWQ/RkxI7ju0fbqjEWpvJQW7iKSCELqQq
	2JYDRUQBIIAmxXSstIFhy00VyNZZ6FXlZbaKUtBk3jjYQ1XMpHM0CuI8Ux+jc7JywI6hug
	X3gXGlQokRCAVDRSG/kCihxLO4yu3rU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P31stlk+;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD9FB6135B;
	Mon, 14 Dec 2026 18:39:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FD71F01568;
	Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273549;
	bh=mObAVQ2Arny2yyGFw/X9jaLGbIFWRkJIx2FDFHdxNME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P31stlk+Hji6r0WZylGLTgMvD83GhXze8LDKw3nj5NZfI1vJ4rqThHPfM5oh3bXeb
	 kDkUC065akXV/upJB8pX48qL3hJeIhIkFmPt8/whEC1dq4AsOXw6JK+LPaegG17n/9
	 8wmCWrWwLXvTNZf9Bo4J0lxTuqKxtxwlE7jUwCdaKW/D9jy7vewyQXAi+3qzQjep/U
	 b2A4yUxSeyUwuSk1Kc9eqhXOHypHD3Jt/k2IGqG2eNFiQzBmR9MslrmzUBi/mhJ4Ui
	 44apzD0DQY5EPFhNOb51oA5DjydB1VOnS7kqnl102Yp4NNIZtX3F1y52UNV150bAFS
	 FF3PK7/yNpmiQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:16 +0100
Subject: [PATCH RFC 03/10] arm64: uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-3-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=711; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xm26giZi6WB0G3pLrq+J09zVAlJ0uC/sffZURLDenxY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDet4U9FyjJkRcVMgkdeMNzGUrqfytGUJDapn
 CMZwS0eKaSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3rQAKCRCOsFbVPuyx
 LT/rD/9XjdkAMkH5jlJh47Znv+P8Sg40ecozNsUOuhNraWvdvEwxWmVn1RlHh7owS1U8Lfs7091
 6W25m/DldWrAFc1OrQ0ezZL4ht8JuhpGlpzNBj2CQjBykl+ZJdEq6oyhx2PBKXcn4YSW8dCn1f6
 DHGrUr9A52PndvlIyR5LgNG2DF6y7xaHvFKx/6P8eexSv5ZhSOIPHNvTEh7txhfXr5M3f0IR+RL
 6uLygcyR1Hua+L13lToY7/3X8/ddHEARaQeU9HZ5dMQogVyAo+GKBEGTh4+zRPsx55GZ3sz8+Ib
 2HR/S28PrX8emU1lCUwooQ2mkGrx/XcdDVI4txb5MHuxNuV0QhTcMpCuVy+XSqmWsqSx4Jl2FRW
 UwjOE9gnTeUi8aX+XK27v0Pk21LAS9tGQcYf8GbFgIWLdrv9++tgNIgIY5SVylEGxe8YYZ5G7JN
 1/3Zn4vWd3T+CExLq9clGgeFOIIyw+lRXt7ZIGGN5GmgjWdOTIQ83xhIu0JbQluw7wAYtHA0YOd
 Eu7nJGOI32kpZLlWYdZdkZQkpD9OiYKdXmnq7vTQzvLVCDt5xsOxZTG28U+ewd3nBMsRPYIUWup
 7kEHEs3VjAq3XOnJOBuI/oEycgEuzAuK7dPYcbUemoXon9oeCd8LHf722hThMq3piGMxXWX959w
 HaVF4LVJKd/Sn2w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 4exnyjggs74g6ud5qs367pti7rs9ppwb
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4FF0420011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797273550-744151
X-HE-Meta: U2FsdGVkX1/pv+0GdDrZkzXpoVQEJoY+8OnutOOX+GjqhbZjy+m8Lvq6nbiLsQGdxTJNfmu80jMT8btnDvftRfC4b80G4Rw2ACWxCQYc6JtLoORJe7KPMonVSzbLPdrTHNrv61ZjoOAP1D3uKKu4tL6h5tfutTxabxt1pfC3T7cj7fvMDEm+ey0PZwJRSfefySmJ93Oj8LrFx9YOY57//9KBItBJE2XvoGDGnxjv2m4Yl1GOYsLRekJCnnZzinaq//6pui8sfZwwZUiS02fJzXKIsod72vSqYy0pWCMT2fXttjC8PC4t+7u9DDlqS1uyfpnYM5E0qEOsC1ECOb3PGo8CoeVqHetxAdMaS5KnXVNtXUWmUod/z6Iq/AcPU6y1d+88kAFpeSkh2+kJ2hvVakw0NmPDPZxPpj9mjS4VEwPZC0mHrvb0FvdylFzqDhaCPeu3TX69iwi/VcyOWD2b4oRK+6DUu6zZjXZlIIf94VU670nDNT0Yea2VPp+jombx9JCas+gvQXcg3ZnyxP+e54vocSKwemffrTKVmCjq6f/SSqsmx4Wa7xMgKacTWaLbNR6W6RZKY4Wu5lm91wV7+gk/3eqZsrfpf07k6ZXP6KtyS6YcmEWgpiLBRnnTzunqZKzUwl8yUXB7nZwinKwj9ydYWpHD4c//ZWDSmdpCv5j5xd/y+eSTQ5L+zSURHP4NW1m0r1qp4JfMfTKo0O+xbfEcK/IAH4RcBmc9iXAsVIrHc+OL0VWQrLWdqf8B68QXAc0gFM/wSbG0VghY09f95RopZ2aV5F7xDQyjtflRskRFJ58LLZM+zeNCSkLANQ1w/Qpxfr71N5Ju1RoKEWrpSdpuq5ec4udBxLeb8C6WIP2GdZ1ds0fVBkp47Y2JOdNC21oDstRLWIDTyaRvbX15yy775MGsEo638D4v7MVRjoV9uWc3E9FlpIbcG5eg3iBdXcARQ1oS0oW1nesu+uV
 /szgw6vf
 HJqunCaKx+iZ+oG75stvMW87qYW0TSbCPwH22qqMDxf3hTtFWwsHFQQNB1TMJgSk6CxhkbVthzdFTe3+EwaV47chjRl7ADDolluR5eaH8Ci7nhQ5Db/dcKo0yCeESurvbdAxLDUheyF36S2RMyHsH1iQqvCO9eeij/jb+RWVKpkytpFpySX5V0WYH6SvEE/DsJF/1Cl1uYpRGVn1Fz/yhbTqoiA3J8AgcIv00uRi12e5VBs3zwn8j8gSn267zpTOcCZrnn40t2Se8oQ6vbyrxvFobBWg1fbtdDSEHA+02B/ZcPbPgEZBTt4MP5Wc8LUZuFfiibK96zAyWoRj7yswfUJ9LeNazjarXVpxLTWPRZHFdw7I6+0eMSOXTvultehQEBMVhGT/laa/y3eJ177fOiOLlwLDonCaHQa0C1y0Jv9/nUDKBg2RN1lTl+mpIR+6BVLfY6eELfJB0aQczA8dxN28TnQZyaEJJWmPJR3uxaLbMU3Nrjyh7jpawj70Ju99lBF5Si19K5mHYLco=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Call might_fault() in user_access_begin() so that lockdep sees the user
accesses that are done with the unsafe accessors.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 arch/arm64/include/asm/uaccess.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/uaccess.h
index 9f5bd9c69c24..9f5472dd7e0c 100644
--- a/arch/arm64/include/asm/uaccess.h
+++ b/arch/arm64/include/asm/uaccess.h
@@ -415,6 +415,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr,len)))
 		return 0;
+	might_fault();
 	uaccess_ttbr0_enable();
 	return 1;
 }

-- 
2.53.0


