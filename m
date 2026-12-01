Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 124A8606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 14:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWE/dgJ6
Received: by kanga.kvack.org (Postfix)
	id 0A2DE6B05DA; Tue,  1 Dec 2026 09:53:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 053436B05DB; Tue,  1 Dec 2026 09:53:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED2696B05DC; Tue,  1 Dec 2026 09:53:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 94FCD6B05DA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:53:15 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2E9381404BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:53:15 +0000 (UTC)
X-FDA: 85495707150.07.377CD23
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 935F014000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:53:13 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gWE/dgJ6";
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796136793;
	b=whCBMYCGXej1TYyBkwYZMjGLqHfaZM99CuI7IygEYts8uaKTP6xcfZtAC05HQShPq8nWHj
	uW84CRBkdLD80gk1yAqmwtw8oyhDv/MTPkOFFbJLTdgYJsc5lMfw+m5XmLqvVfpAINPu4m
	c6KqvRIsSRkkD90wxbFQhmphX/Md39s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796136793;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	b=zWFjPgwRMOBeZaxLMMw3/MntP5iyIUramsDJ7RusR67NgF6/2qf0RPlNXDlSzSj3YjhPYC
	Lgts76vHXfzkzBtjmktrd3/ydJe0pAC62kJhZC24wivgqZMAPigxmqBadxOK5hbmoggp/J
	5ajW8yTY2n/VmNmJN+wgLn1YELhGYK0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gWE/dgJ6";
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3667662596;
	Tue,  1 Dec 2026 14:53:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC351F000C1;
	Tue,  1 Dec 2026 14:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136792;
	bh=ZgYpm0Tlh1lqOb+pSilzu3Wi25JrRXiOO86hdqxQHr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gWE/dgJ6gwRGptA4+bzY9EHEisHBQB4aEv38TExeFbIW+whnNbPTFOClS9UC20lxD
	 QLzI+lVZsD/xDAqsMnvS1fv4YJEYioG3EhfcvZRG95+fSPK+ugS0rqVL5dJbvDsona
	 ktw1MnK6cCzhL3na0sKc2q8IaR59TZXjZzyn+5dLu9Dyr3kVMdJ8TqT3e/BR1JWex7
	 POcWNfexb1clXnEwwwxLdbHiNvPfoSPQVwe8UONSIomY7Dla1NQzDp0HNS7OzZLWol
	 OVQwWW8+xPq/C5DhwL2J602IqrDwB7Mk97QX0NWG+liGC5ONMTkmswrTi4BIBy8q+d
	 ZbWJhBajCWdLw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 3/3] Docs/mm/damon/design: update node_eligible_mem_bp for changed behavior
Date: Tue,  1 Dec 2026 06:53:01 -0800
Message-ID: <20261201145302.91868-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201145302.91868-1-sj@kernel.org>
References: <20261201145302.91868-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 935F014000E
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: az3xqxwn751ar8cef68uh9me73r69gz8
X-HE-Tag: 1796136793-491168
X-HE-Meta: U2FsdGVkX19g66UDLHZ5iE5mEJh7z6CAwXd7F6tf0HvuKDFrSCAh5K/lGZokrdisliS9UcjFLVfo5EmaaHm/0KWdzBnswMvkvmV2yOqvniQYsECRryFJ4JJdHO38GpBzFqfB3xHaO4eK9iGcqPV6lUY+QcwJ8P7pg++lcYFskVkIrMYVDZZx0MUOEt8XnC4BalCtLjItDOm5eee12Lqf82bwsKI5uhwDKU5DtNLV1afPDoN+1VwppSONvOYqrhHpp+fA+NeQzYdqwQHewujcqVuG3CblC2SOU1bs9LIa+LyGyd5mZ+eVMlqmAnaUsTnihe32bNyto6m/xCUiGKJ9h8xupzZiS/kwtEats10ntP8jJuT03ze8mJSR8xjbsZA6gG0XOhPuLF05vd07eu2t9KVskJTsk/sf0EsDtHZ6kWR5FLP3fNqZNuQgxDHImYDa7T83U30h0r0jedKNjRAtaktO9x0EG7zRWrggQPiB2W19RDUP2F/wCsZlOhc2zH/0lRaevDOCU8KBtJ194C6TEVsDZfjsKgPu96ZD1wtAcFqRaGK0xpTXR8xy+uNaF2HFg++1M4vkK1gDG7kyBW37+d6Qmj6KwkC0j0PIwTVOmM/X7UHJzzzlup+YBLhKXj/TLbWZ01vRHKsPWT9GhqLj8vxqZCXk8/UFbNrF4ov/TV2L6HrZT51E8u5M08namUyqdFPBClle91d8kPvn+Esh9UPdmXA6kCgxyE5tfGQ1KA7pHHuwK0aHbJc+feYsXPU/gJDWwJH0gq66QVxljBSchEu8k9aEXuC4AM09Tp3cDIpftLO563vjeDLEgCZaH1nj40Y8WSlMD8nnqZbIWXHjnjGbsQK6hWGxPSDAqZdl4//y4tb2sDk4dB2HLh87eOc+cHxRvcJQAkLKbJIlBM6a831HY34oZknwOf30gT31py/WSCcBvp+O/i4z/qc3p6A9UftgWI8K4Qr8p9kosKt
 WAK58p6L
 Wg8uZu0Ym7d6EMYLc5iQ9+Aoexb+/QwmKfrnd3kyS77Hv9YOzSomRmNnBkXiK07O6PKp2mny9SdUzZPAMzCgMzTJlekeIyrdR3cS7mFWIjfDCfrwEVn+bx73MH4Qj5iewYAnXpzPicr+QAR+LlwKEpFyZecG1iNAZJyhdJtKn/lmKVrNgKclKNOPoCUuoq8Yj9dcLHQu9gVLPNj8XB7fjZEvJ/GWHqILd/MLZPZlFeOcZO1N0YYxCDJf4/nmltWSTBhQcarrhH2wKojICnkzhz/AB1CHvLDKLXvR8PN/3+bYBRlIU+bEPUrmkex8cMlIMaZELe/11uAypUS/TUZ3jgczRlZf+B4kdJYcJAucCztpYO/Oy0Ww0SOd6Hl3pJwhvoPHBICzVizXyofAEXl9/B/pj5usF435Wnf6GFjKp9KBY3MNDG80GJ3bfw6nTXeZIVy1dhKUwOILH4ncoxf5YK/aaVhu0xdbMVTd8H9fOARzdjqlZl1Og6OHmAaVdSSq/sXNI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota goal type node_eligible_mem_bp quota was accounting for
regions that were eligible by only the DAMOS access pattern.  The
behavior is now changed to also account for DAMOS core filters.  Update
the document to cover the new behavior.

Signed-off-by: SJ Park <sj@kernel.org>
---
 Documentation/mm/damon/design.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/damon/design.rst b/Documentation/mm/damon/design.rst
index 70baeef7ec91..5d383fb7ba4c 100644
--- a/Documentation/mm/damon/design.rst
+++ b/Documentation/mm/damon/design.rst
@@ -774,8 +774,8 @@ auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
   (1/10,000).
 - ``inactive_mem_bp``: Inactive to active + inactive (LRU) memory size ratio in
   bp (1/10,000).
-- ``node_eligible_mem_bp``: Scheme target access pattern-eligible memory ratio
-  of a node in bp (1/10,000).
+- ``node_eligible_mem_bp``: Scheme action eligible memory ratio of a node in bp
+  (1/10,000).
 - ``hugepage_mem_bp``: Total huge page to total used memory ratio in bp
   (1/10,000).
 
-- 
2.47.3

