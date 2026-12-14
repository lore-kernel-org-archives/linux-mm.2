Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCE0A606A681
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZLEUxeR4
Received: by kanga.kvack.org (Postfix)
	id EE0A26B05C0; Mon, 14 Dec 2026 13:39:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB8146B05C1; Mon, 14 Dec 2026 13:39:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D810E6B05C4; Mon, 14 Dec 2026 13:39:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 29FE56B05C0
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A5A9AC04F8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:16 +0000 (UTC)
X-FDA: 85543451112.30.98B1DDA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id E5CE710000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZLEUxeR4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273555;
	b=fSx5USZII2BVhOt/tV2vzNMWnq8YsntfrVxve3WYe+E1G/RixUH2YU5YrXddIlxanF4Kvr
	ZgauFQPNkIXhDzS6hgWv4KPA2VSXrbFoiECIyMXHX16VPMy3ssj5FhayPQNZoVkLDxvFll
	m2AIKMZ7X7j/yi/wZtJAyuIAwHYPwOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SiXZJu3suzvqC/N+z/wA7UigHFob8FjlH/RbhxYNh8k=;
	b=KaHOXqE2BOLlbZN9uVz1sYx7s8bp8DreytevvNs4IStOFjGtzbqk5GvDfC+CuFONtygPiZ
	pZzYpC513zaV9yZa7O+44IoFlei8tb2gM0vGzccekKhn+CoSYgq0ErAhaQRIXehQYYThaJ
	36C/wvTRAztaW+iXUJXKolNJDYD9VLY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZLEUxeR4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C9C440FDB;
	Mon, 14 Dec 2026 18:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABBA1F01564;
	Mon, 14 Dec 2026 18:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273554;
	bh=SiXZJu3suzvqC/N+z/wA7UigHFob8FjlH/RbhxYNh8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZLEUxeR4tlWhA1xidKAVAngz2ltsTyDzo4QCH3tGZPdW8cKNucgn82eo502OrmE1u
	 3fMu7ySjG6o5yhWCors+ulGhv/ehDi5ORCkQiHP2ebijVMl2JaZqqkwkkBfJwXLWyY
	 QasPaGT2aiKOnK54XFbi+rPUPQUCRP6RwlN3Dnqp4YX4LsvY/Xp46LZ9ZFc7MyAWlT
	 GgCd+uD0DIIj+6VzHnOfF0vDRgCFwMjD7ZQpJHA1efxzuae3Fp9fhe2wuHKVGWCSXy
	 k0lFLNjhdKC+bNnOs6/AokQn/ooCSxKHY+ZemO6SEjtMgszgt34M8EHG/9FztHlmwx
	 ZZd3BppDTAGwA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:17 +0100
Subject: [PATCH RFC 04/10] riscv/uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-4-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=712; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RZ0O4wFzUSGvEQ+PWjCIXWxL3Gnqz4Opp++j4AM71Zw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDevLBHcMlyaJgK+lW9TsTaZOSpHSWEnFxO6V
 +pDXt6DSiGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3rwAKCRCOsFbVPuyx
 LXpKEADLi8AmQJnglhvuKTE5RRgMUHP37JcQ/zY1f1Wg46bCN9oYgDfybvagx5107kj/qe0urSJ
 oCqjl50R/tLb/X3609MIkCpcZ1N1yoEhAyjWyp1teebOAQ/3cTK0C+0JSfoQkgJs9YZsyqzbIhU
 AhPnSd4Jq8CvZsHP3kaXr3wOK7N7pGsp9SCHdiSNyMEi0KLzktu7n1qS/QlwYcBcYHb54gfLKdH
 C6IjYOrdFsx7nejJ5n+TIOsc1fu8HtbDSeqlVdx8Hj1FtMJ2GifcQCoCX5xhxUMbcT600dLQ5Hg
 2X/VZvpN6CybpkKsMm60f6KuMUl0BpsWu34IZd8wZ5t0vBrS+XS9Np4IYqKTN9njepPFuUCRibo
 lm371eafwDSzPNP2osKneNknACCYadpz9QprpXokWJOBenDy6ahCRXse29k4enzHadb1qzhyPnD
 FNt8CALXlrXy6Z7aTfFUNc5zI2vFQrG8l03Cz5vF0nIWb4jCxh/oMbOAdpuDe6pB8jfxrtNNS+H
 aXnE62p/5YgsWZPMnV7a+CrBvcYx/TlLQnzzkZGSN/7pxgVIgP/6/AR3TJalsE3dmQ9/rW8MroJ
 kESNuh0tREEclA0LAW5shoUuGvfxdiRIi1jZu/oflhuBIOe0cQcgMSWDPYnDR1UguKLqSdSGUHb
 Kqxk3kvLoZ45JLA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E5CE710000D
X-Stat-Signature: xnj1sun6x6swms3ncqau3bs16mi3jixm
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797273554-425321
X-HE-Meta: U2FsdGVkX1/jYL2Vt2NYbFZf1gT96VVIs2NWK3q21ZsklRinPkRfPos2PfMfHUqdcYAYKf0IZPSvNE6PUG5IqWDzp3AhR3bE49DGUGkq/zE0GRQ3ROnEqTFRLHWufMcJPuIc8L3RX/17XfDeVJLWnWXah8OTot2jIMFntmdDxwsH/9Ea8eiXr0RT7gLqnG0qPkRLnhPY+x4aCzjBf0xMb9sz40Mz7I6rVH8Bxu+rlczzkK9ZQjpzO+qAlzdegGYCe8hZ2I/1+x8MT9uTmWeO6qRw9Ah1yXKRInQom3b+qMkvQXZ+VMd9gRFIC9Krs1+JcZIDSLhkAb8aVPO7TSB0Jm+OQYijKwmc3nsecnpITrhoxQQDV+D71KxawTvFDv6ybsGB0H6O6f9mnY8PHqvFYHg3FKd2aun9QRb9AzpjDB1PBPitZyraoAK/w9VZydU6KPhjwDWZswsrzYO1+gk9Kk5r0qBRr9aW3tjYNuvCER/8tYbqff0dhMlgLbAG7g6dcEau2SeZ6zkdSc09NXISK7gL89EMlEQmauMEPCdm8TihIZNCTwNCTfPYbl6PgL7tSN2PxxPPce0SrDwxNb+k0eBKzs3OMIa5CEBr7d6y3V9dUYKUvQYFbTSP3WSmlyvLgnCV5tgtgQqT3vTw+/TYbL5EbxtY1EyvxVjJUwR2jaHoMgFsryDHbIt9tbegpQtFuuGHjv1msSkKhGrMeH9PIPUqxPzaHhof7XzoIMiIpAg/pV5LsQjaXi2toW82Rp7vPU+eNnQsb9Y8RA0DQ/XfuzAHfMqIXkHNldagEoD7ZP04bzvFmZciFJRtkuB3+92QPG+mBuYRAYhcaTaZexucuDlI6q2tyAXg81lGg9gCMY/bECdyhbMxWOzLAPptDIYDxGHaREHdZDiLnstby9KisgcZl1PicIk+rE3jhYy1yEF1+A8g1dNKawzUwfsusx6f7XasIVrjjPLLzWBTs0g
 8NRTBtyC
 02HN8mGjd2WNszBsi9xOCt5elgrvG4yCEZ9L7XJkbTHV3W7BjRrM6zTf1YYCOFyZwUVuWnmmxOs9ma7E4GXG45LbS9joh+h2gvDXEK56rntL2ScqRKnoiq4Zw1ZU6Ha9DeYIoixsAKkWTL1UBiiFe7D9CoOhOyGNMafKW7sep25pQsG3KzqasO7acCvX+WdBlsojvEM0i3SEDHZbTm70Ydxi/5iogRPQQejbD2AsxYd4TUkSlSVIQFD4cG+qCpBBD3+Y5BoJk42CZxKsNDvqVqUmcASnpgZyR2+tApa8XFs1uQSAiVirrndqH7y/1bKCiXR3E4UuKfdaPBYr/+mQ6PqCbbEjInp9nzE1RZEMoqfoA5zegx4o8o5csAJpYxSu8hpjs6CcIEW16BHuUgpwHejRxOOFaA0a7txt4JQKicmpiJIFjSN/HGVlKYrnJNGs2pSkTcifLGk6nWqc0SCC1Wg9l/9RPHd3yqU7DwvnWisIg2ZcN+A9312WZlZyNfx1VwxWtztNufdBMsUA=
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
 arch/riscv/include/asm/uaccess.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/include/asm/uaccess.h b/arch/riscv/include/asm/uaccess.h
index 5d4ec15584cf..914c82ce23d0 100644
--- a/arch/riscv/include/asm/uaccess.h
+++ b/arch/riscv/include/asm/uaccess.h
@@ -457,6 +457,7 @@ static __must_check __always_inline bool user_access_begin(const void __user *pt
 {
 	if (unlikely(!access_ok(ptr, len)))
 		return 0;
+	might_fault();
 	__enable_user_access();
 	return 1;
 }

-- 
2.53.0


