Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DF57606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tf0zeig0
Received: by kanga.kvack.org (Postfix)
	id 189736B00EF; Tue,  8 Dec 2026 21:02:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 161116B05B0; Tue,  8 Dec 2026 21:02:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 077286B05B3; Tue,  8 Dec 2026 21:02:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D2A486B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:02:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3449A12028E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:29 +0000 (UTC)
X-FDA: 85522795218.27.C5C03B0
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7DA0F1A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:02:27 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Tf0zeig0;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3sLYYawYKCN8TVSFOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3sLYYawYKCN8TVSFOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781747;
	b=JWa2AX/UNatEVVlt6Khi12wjh1c/TGadaigjiB5lVtAsfJoFERFJq15PMOp/3YPadjKwpg
	fG4pfUSZD9qS4HLAZ9WIq82aAVGdOUAX/245gt4JaLAPJuKOCpwOTnXDx6iaUtDA8iV7G8
	SttQUlok3gwWQPFPxA74P+O1WK9X318=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781747;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
	b=kHg8QuofU24dxnt8UkZosg/ON5+J2R09zj1EVZKgtD/XeOFlO+LA6MlXwZtgb0C4CivbIX
	cItP00fyFAMn9t5z3REWZs0+RrFenYzr0RQf+/bgk+Bmdj8/Zek3tkVJ4EOKPJNm0w8+9n
	492xRIkWPgoSmZPdqyJy5unmCojrcuY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Tf0zeig0;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of 3sLYYawYKCN8TVSFOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--surenb.bounces.google.com designates 74.125.82.197 as permitted sender) smtp.mailfrom=3sLYYawYKCN8TVSFOCHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--surenb.bounces.google.com
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so882047eec.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781746; x=1797386546; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
        b=Tf0zeig0cc0SbKX3uYJDw8GaAS7A9yKx6PtUVBGHitntYlcW6X0G3ooA/wfcbqaHNX
         nlt2YDHRw6fiogo/IQcTxc4fTYDG9/IpygqccnuBreyVvPjeOa4Q45cx2e8cTLgpmIl5
         Gl5VkET7WJw0ajaQqockcEzZRBNMDnBbdcAhscg6verx54zW3brBpsFbnkg/+7w20VgZ
         Q+kZE+IsFx20hXhWJe5HI6RL5TfdEOTDYIR8JN9WCmkMaFI9ZSoheLUeV7uah3DFTup7
         1aa/C1SiQRqHVQ2HIs10biWKodxk3sObWymTjAY+89A08IwitWqgivDwTtaheNIX2N+A
         aGlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781746; x=1797386546;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mX6gmMQ9lq3xnflWOzsyepkysNwX4VXKJuyShjJ5E1s=;
        b=NL/8OcfiLeLZ9tvLJp67s77awNK68Yz2oACcvKHdafcRM6J1pCvpWQpsUMkT9XQ/qV
         4uKNYSi/phWNa4MxEUcisE77COK+6DX7h1xeDaobEffsOBvleUmoiA+plxfLntUJ59kf
         qb/DBAW9zKdtiEhhmIwvIkoJexbmNqZQJsDmrSlEp0B5Vxil+8Spe+hRQ5S10qe7uSg1
         9gEimdJ+tBH7+JNfL3TH2z4P/kFNV2YcNUTUKxMiMa+iN6AFp+bWQFrwwmhyeDpic+qz
         cmqrKQajD5rITG9c1ccj4r0RZC+ncQZzTBTzpbmZVYZvxInq1T4e29SjlQRwlh8iGp6o
         UCzQ==
X-Forwarded-Encrypted: i=1; AL+hErEFzcSvxo0CDUI9rMfnuUUSQL/XI4xngd2b8xE3iNGpSIx9M7mICozvLGwOBYXgJyl3PygfyA7OqA==@kvack.org
X-Gm-Message-State: AB4q+uErdexuKKGMQOThpNYxoU2rw2kelJExgG9pVLHGRxN+4JIUSGrr
	9G1v+/shVekdmWICkm6c3dd0TM5Z7ikqAYHeImFiHKpw/VUAOpdQwmfE/hpRT2hxEgy0ybOtV6r
	pf0GRHQ==
X-Received: from dybqf8.prod.google.com ([2002:a05:7301:6488:b0:384:71f1:1227])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:b905:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-389bc3af106mr1747898eec.27.1796781744807; Tue, 08
 Dec 2026 18:02:24 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:16 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-1-surenb@google.com>
Subject: [PATCH v2 0/3] alloc_tag: fixes for module tag area handling and the
 show_mem() report
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: kgqsew46bsmbrdorg4x5rqy1hxtkbwdq
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7DA0F1A000B
X-HE-Tag: 1796781747-958409
X-HE-Meta: U2FsdGVkX19gHJjmz66Kf+E2CheNUvzDLQr+cT61bn8R1Zs9yA8ojaff0I7ovTKG63iHN+TlQ2zPfrFEZpqFt+VA/CYbCwo7gsPHfYcgv78Wof+8TzK6NI4K3R8r9cEqnatOw1xmss1e8YY0fUlcGzOMzC5DN6dgLmqyet5STihsK8GdjIE+AxYFXLcNJDxSGjE+JWukyFpZVI0XKzU5dsfM82xrvKiyTK2W8dPL1MKY9LtalZEHEQPptj4U+VF0thF1LR7TC2LFGY5bnw0QjAw/HKrUE2IOqJIxU5qBjGie7ckOC67iCHEdbvMscDZTRzyerZAElvzwp1Ee/jcRihMwKGMAoIr0Me54GRhs3xRwK9fvFop5iWkbIAQIhAFoYU57/Jslqg1aTWSBOBz1qEQmJw1Sf3iQCykyiIp2neAGxDd5zQLJ9AsgtgxqpKAzMXEpCIVrQstBgM5VuIeWeIm9Hc366lR2e6PrImLXJ5pWEok8XgtcJEBmlUPa8y667zuxjN29x0ENsl4wwCEvFBLVXRyne2pIBtzjhNf/7PHW7hA9fTFIVgbrzYwKVPVAJpNc/akWOfeoIwpzIGNy4Wk5SZF+RY8yaX0pHq9Xu6oJBcsThrk62fV7PaKtL/Ix6F72XNjFtaqhJiWOfNhtZGHI3i04NfHuDDJGVVWqpo2RPYWOXg0IeUJNSCIRlcAQzaJsIlXBMxR1MtdSM4yGumXZPqwrmOp+BzRZbY9WWAclQTzKzuu/r48TNXXGxf4rZ6aUd8Z9RZmxddlsqFjaVIEilkApONLZyeOMjhsYoQgsJAHzxPwLc/khcZBSmHnk6DFGuf4HS+pzGSrqaaIPX2Pj7meK/Sh9zNNP7VBTxebqAZlr/+itA9h8aw+C82+AwTvsxFjgVvytDpMgcqgftOYC/s20DXpro3jfi/pPpnfiMBryy3m095ui+4auuWKW1H7Vub2AmVqiNAengug
 KGEZ3eYB
 Vc6ZO/qN2s2CfbFYrv8VyNg0uSuj1L/pj8pXxdSlgTrfodwbu9VLvu5kH9cIxf8kr9hnieIT+OvTjxXxg0zahKvXjlhIuR+6KhGPWWk/tAsgJPMq3H2/ofD44S2ltF7dGw992xe7xFdb4I0jf/5UhfMmbh0TF8i1Xpbo/XhbvKviRZdDlnSYwuegwuFNNM73yCfPD2OvubIZT9qKLrTQZdcdrpyLG88E3F2XNnJ+sZ9dwIEebmPVwan+/l9Hwa6FzADGnQvLD3lFNd9kZVj0ijlnvlWf+9/ds0qJJHOd8adOQh2j9RhYT7ewPa97eUxtSFo0qZusajto545rECxfWK8O2r1UD7ZHJBX3MuieN9v0vCwZJfZxZ9qT/VdcL8jICtQtQ/72wYsFB7I/G7FSscFN2IpD5In/xibRBpeDInfaW2UgtLxyDuan1nd/75PEyfiMtyZxcot0tBKsk/BOGlgHKgIAoaShhB6ZQ3DoU5xvVPFsPcm3WE3oyJft4VpXxv0orqIPSBgrA8qDp4Qf/L2KbgxE0BqSFw3fGE+k6AcXkRDWQjfoStc5N0BLDt1Z9wyLkojgMTxD+PHiucHAFZhG4sjXaKiF7gVTxB1V2/ZQPKH7vnWmNGoYHF9fFYaeLskLlSzW7tloC28WhF0dVAbPhU0Jleo4/1HrVEdVPT5H/euKgeBZP1yZMbWAcqx2i3TucmTc9Yk+1oyKUDXUuNTC0JmCrxmayQ4nIqAUE7JTfj/uvNdLr/uLDFdtAN1kr4NcQjOGAHd+PHPck6dAKo5DX98y9IR6qifElJr15YdGxOQsdzAklC2f00o9Mx1HhtS7U1bplnMO1hOE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in memory allocation profiling which were
reported by Sashiko.

Patches 1 and 2 fix the error handling while operating on the maple tree
which tracks the areas reserved for module allocation tags. Patch 3 fixes
the locking used by the "Memory allocations" report in __show_mem(), which
can be called from any context, including hardirq or NMI as well as on
PREEMPT_RT.

The series is based on mm-unstable.

Changes since v1 [1]:
- Added Reviewed-by, per Liam R. Howlett and Hao Ge
- Replaced atomic_set() with atomic_set_release(), per Liam R. Howlett
- CC'ed stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261204015630.4095988-1-surenb@google.com/

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 mm/alloc_tag.c | 47 +++++++++++++++++++++++++++++++++++++++++++----
 mm/show_mem.c  | 11 ++++++++---
 2 files changed, 51 insertions(+), 7 deletions(-)


base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
-- 
2.56.1.987.g2ec0ab4260-goog


