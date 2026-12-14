Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32911606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXTMXEwJ
Received: by kanga.kvack.org (Postfix)
	id 4A6AE6B05B6; Mon, 14 Dec 2026 13:39:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47DD76B05B8; Mon, 14 Dec 2026 13:39:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3211A6B05B9; Mon, 14 Dec 2026 13:39:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B5FF36B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:39:03 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 50F04409BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:03 +0000 (UTC)
X-FDA: 85543450566.02.586B9E4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8EE7A140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dXTMXEwJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273541;
	b=imUBQw4d1SHD0yBGYmpEciQHMiGPX8DNqkHG+u4lPFhOUArJEiTxDK0JHHCrgiYVe21Ngp
	2yeVJguMVWzZibALZ+J6tZtF5VSRTHwZS9FG1j6pLxrfqGv+yWClWKpBKJytC1ae46jQ6y
	Ar/QGURbnYMVGpJkBE52uBTLzNjGC1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RcvWDp6+HufGXNIyRDEOectjQXhO7+DIZM43I7S/lUs=;
	b=4WyJfmkS0sReSYaEnN5IuUKFrHrtBx6CP15vJv3CYUlcbKhpL/oL2II2QtRAyat8FL9P22
	3DYuJWqijymQAiQqveLq7Pu8E/3lcg75XnZZK4O7zIeTOciGN2lo4MbSRj3LPyGRwS9LtB
	uaMG6r5xTrC6OMXx52vQNQdn1PBztzo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dXTMXEwJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1D71E60E15;
	Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA42E1F00936;
	Mon, 14 Dec 2026 18:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273540;
	bh=RcvWDp6+HufGXNIyRDEOectjQXhO7+DIZM43I7S/lUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dXTMXEwJbdf9vUpek+5RGiZdu9szEvxqejWT+YrfrPzkpVY0gKxuSpGhxPD07sOAx
	 Fa8DdyOG6wj+O5lE7DMfzx2S9uMyA92R2lyGMqxkRx9d2/8zfL+EUYoThCiteUgRDk
	 9bpqTAc5TTJR0u7ZkGNn7OBbPOSzV7lTIQ+4o9GMwEb+902Vvo5D2KizByuqwa0G+o
	 fvyNBSIjBCH4V2YfB67priiVU9VDvUCbp3osDSLwtPBClkzlPtudIh7EG0WlHlIGbP
	 XaR9xqkgp5b0zBH0ycX0KdYz3pomgXKBBDOBE0uGjoLUjLFupkJawlb7fN6qbiAnqu
	 xz8ftlRX9hBQQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 19:38:14 +0100
Subject: [PATCH RFC 01/10] uaccess: add might_fault() to
 user_access_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-lockdep-nofault-v1-1-0c9180dc78a5@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1744; i=brauner@kernel.org;
 h=from:subject:message-id; bh=3HbNuylaozcjz+WwRxuy4l68jzrMFVBvSrjkJtpqYzE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeqpkeN6LLHJ7qnNfSH0XLc4A2hhfFYwGl5L
 +xetzcbQiiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qgAKCRCOsFbVPuyx
 LRycEACc3I74fCR5uf/hGlyZ0cH7T31mmA1PN6lpAwBzqnTGZSkxIP3mCiJZkSZugz2mcGkpaU+
 Ne52okWrsM/p+8W2wya7G/K8lBms8ut8LeSOvqZPZsT6+xjZOu2ICxUQ9LOzDAOopEIa3OuwcWm
 mBfkyWTpNLE3NrRkSHmlAdwwRsXmB1d6gtxiuruJxfhCZ7lpX5UsnI2JZAmHpWTOCz0imh+aoWa
 i43GcDc66fA/rH9uKKZvBQ5IXLwPAwtBNBaPOKHDkI6adzrFC6o0enFy4gyohAK9PO2Dd+Awf0F
 UrVT73wgwbN8sGdBW6uZhgX4prBa2p2vGe7q0/dZ6VU5TeJtxwMNjgE3epaTYGgDQyhnKWEu4ys
 bjB+txlDb3Ho5kTzMJ/NIy4gxc4GD2b6MqiICqRWwgtf/Q4ebiVm5GgsB9B6HFR7/WALSpWJ5Zq
 vpa3QDKSJpEkwBmGDlGR6wKmXdzFP+c1i7sx6c6sc66mZqWKZkgg+EirELn0wlfkztD7K2bOk1e
 DqQY8Tp7MOpdHLT9b6tI1ha0te4MRe6CpEUMU45xeIx+WdErYnJlgyrdW0/9ECrFRf72otY+l4i
 YUbIKBpShtUIV1MA4A3WGHGWa8mrBnYJ2ZesKVkx651a+CIwBu19TUf+IS1Nnbs1GFOUld4PUsF
 yVgjm9yJQxCXjSA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Stat-Signature: 8cibmgeb6hfzowdztcgk88zxzk549t1h
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8EE7A140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797273541-667768
X-HE-Meta: U2FsdGVkX1/zVEp+CrSbTpuIR+vx9bxacDrucxYJ0aqEddR1RkoCT4wzyoXMLdkKlPTomV38KGrg8PQ7F3te0TH0pEamD47/ajKC9GMBVu1rDeJYsqXCcTaGkaZu2gGCRCfM4Ag/UANqAnjz7piczFq21a7isa5LU2do5pg/hC4eY5cC/NrLrq9Sgal+rMPN/7loGnBcpwR1SbszCaYyp/sZWo85m/CfDK0Z/Z0+IjrJxUvqYIyFFFPdSgfzKFnklYd5onerIP4KB706Aj+RvZF1wVzBl123tNqOTfcidsT7tKCZvxWlA+wNUOco4JRQSfzNKd9lF8dwkEc/wBAbZk4DaKnwdmb9oFUHu3Lo+/ZMhnDLnGgtbm+u9KYZuqCPEg4NYwiJFKvRrgWUvU81YDV+CSPGpRpw8jb+RGHnmdvM3LDsjCHHxjiyQDiLdrWENTeMhwVDi3gOZE/isV7/HO9HYiNuRxp75/sV/wP7zrp7BqA+zxlSACwA9I7/GAAgL9LK6ATsm8N20+6lvzS1Ta6LjuWyd3j6jCZVJfTJnJ4PmRHMFn727D4XTVNp88XXMwbFDF82u/XEv3NzhNIv3t61kg80xecB1Jangj6EaHp5azFnqfzEuJ5+BawimEodmObGFd4djaLd+iEO1ao7Yt2hpwsZQLRzuNWzRx2ZYBfDmb+spxF9RTo9EfqOx81P+4tpKzWHLrwdCsCAmaLfOzL92qR+xTEygNopOMgLnGuBlPpvXiFGGYKdd5XWU4nqTTxNZJ7Azm9nKxV7DDC/sij0OnaaPxHE61PtApAJ+RfmeOY3Dq9Jxcf0r0VDQithac7RH+kTWB06KyeCcpsekKAibhMKH6wiXCrQs+jXN0ftXDWnvPf41CT7stmOxdJPLxi16ep3A0gWWPv90CjmcnJZMSzC4bxhL/UWkRn2iUJ0xZSfxSJzDbXws1G8cDtgd4or/EU6W/F9oDYpPLo
 GYV3NLzj
 ihRpLhlGLeqOSHDJBCe4wETMx0c9iZqHeYFXjG8WAuLn5oK5Gvt4kAfW88pOHszYBLXAq8QIBoadr7hS9NOVfYVbdkSKsCqSAv7gsSxxsI10k6dDe3vLYgmiay0TFfbr4TANsHkSjYw85US3vujK595XsOLTQ3v9lbAklqudenZonKV/JJ/n7100KXt5kJEuZgl3AtvNhrnju2bgnoCNUMXQeBzEivSmCQ4gOYINQb5Y1bNjUeXU42g3eV6J94Riv0ehRmBGpWLx3DXSeP9JnSfTsaUaRxJLtCQI9vmUGRWKrlgMFw/DSQbHRbBrWw1w3/FmqFUVaYgnEtaFTiR9ngMgoB/FB52oMUhV4JW9NN8h7SlG4NgDSsqsHPzsJdIkux5RrqYDgvLVO4fbElSiJfy+xMI7KFxe8cZcLELl3FKEAiIuJUYs88oFUI1f66dUpuDf0sWB2sik/wBDHp6uNu2A8/gdacjQGjeTlhsFZPezRLT+EHoNnBVg3FKMH9VDhqhlcpjdsG+MSA74=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_user(), put_user() and copy_{to,from}_user() call might_fault(). So
lockdep knows that the locks the caller holds might be held across a
page fault. The unsafe accessors don't. A user access that is opened
with user_access_begin() and done with unsafe_get_user() and friends is
invisible to lockdep unless it really faults and the fault has to sleep
on mmap_lock.

filldir() does that so getdents() isn't covered. Neither are poll(),
the signal frame setup, rseq and everything else that uses the scoped
user access helpers.

powerpc has had might_fault() in its user_access_begin() since
commit 7d506ca97b66 ("powerpc/uaccess: Avoid might_fault() when user
access is enabled"). Do the same for the generic fallback. The
architectures that have their own user_access_begin() follow.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/uaccess.h | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
index 67cdb0a4f583..35bee9c92581 100644
--- a/include/linux/uaccess.h
+++ b/include/linux/uaccess.h
@@ -685,7 +685,14 @@ do {							\
 #endif /* arch_unsafe_get_user */
 
 #else /* user_access_begin */
-#define user_access_begin(ptr,len) access_ok(ptr, len)
+static __must_check __always_inline bool user_access_begin(const void __user *ptr, size_t len)
+{
+	if (unlikely(!access_ok(ptr, len)))
+		return false;
+	might_fault();
+	return true;
+}
+#define user_access_begin user_access_begin
 #define user_access_end() do { } while (0)
 #define unsafe_op_wrap(op, err) do { if (unlikely(op)) goto err; } while (0)
 #define unsafe_get_user(x,p,e) unsafe_op_wrap(__get_user(x,p),e)

-- 
2.53.0


