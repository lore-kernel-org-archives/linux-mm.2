Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9ED87606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 21:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myVeK6PN
Received: by kanga.kvack.org (Postfix)
	id B3EDE6B05B2; Thu,  3 Dec 2026 16:41:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B15D76B05B3; Thu,  3 Dec 2026 16:41:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2BFE6B05B4; Thu,  3 Dec 2026 16:41:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8C45B6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:41:45 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2033BA018E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:41:45 +0000 (UTC)
X-FDA: 85503994170.16.3A08CF3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id A8F74140004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=myVeK6PN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796334103;
	b=xgvwm78yLzBiAxOMPxTT9w8+P671XPCLR92NrvBV6jj/8jw8Q2RiTgPV12kQCJ5ly21xgV
	6RcU9jpP6MBGaM+y0lusyxpz5mZ6HNVrdBjZxaF72OoyBqZln/FZWoM9FA/dT5SLOvBgPT
	/oxz6TnCwxXUJn4U5lJegCJ2ZJo9fDg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796334103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ArTKasy8hu8IoqPdwSvovueiEnGCgXOZ04JqHeLl1lI=;
	b=rq0koMyhP3ucvkaz3+hSH+68Y27Of+a6vpwXLLHLTIR+2Mi+qMvgsVMCwNUP/ar2Bh8EJT
	1VfsC1NzadRjrVWLDb4qWoX/a+nF/7acPw2/ge+pxYXNvFc7wo8Dz/CCF2Ew/XaoekCHCB
	UOBCyoKmZzFuGe3J8rjWeU1UPptnGKs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=myVeK6PN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 355E9601F0;
	Thu,  3 Dec 2026 21:41:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1EF1F000C2;
	Thu,  3 Dec 2026 21:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334102;
	bh=ArTKasy8hu8IoqPdwSvovueiEnGCgXOZ04JqHeLl1lI=;
	h=From:To:Subject:Date;
	b=myVeK6PNauEAEqOs8+GPWxCxqsx9tEW92AB390QsHt6myNWfaqTHs93lSRDNUvlGH
	 3HeWgKr+k6iKfk1kN3c1ck2xvbtEJGchEZnRyfENEywpC+G2Uqlf4lcjJus1KZJQup
	 sDjMqGgmCOqXjEYggJ94c4noNFbzuytP+1Tq1V7UO/MCiKibMtPwqrarpl2ux5VLRq
	 kHwxIZZ3rMGOm1WmOqS9adJsotHGXZ/v6MzizKcQABRdhVuYU6eY4xeF/X3TW4NYme
	 0C7FakeUWHBkwTGnOfPlzH3uXI5Qhj9i4dwmbGwOnzvnF8ZVx6ZqpHO2rbRe7beZqA
	 S7PrPo0Qst5Og==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	tatashin@kernel.org
Subject: [PATCH] MAINTAINERS: update Pasha Tatashin's email address
Date: Thu,  3 Dec 2026 16:41:40 -0500
Message-ID: <20261203214140.906970-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cndzscor9tbs88iaip1rgj9wrer8x3dw
X-Rspamd-Queue-Id: A8F74140004
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796334103-702755
X-HE-Meta: U2FsdGVkX1/EBG13kEtREIo/9upgU6LXSPE7ccF+cJAnB2U/lSzflwbk6lNeNxQl8YTyGSQoalv02JDR3VjjS0fOhQjaa47JIczf3iP5Y+eGN/ljFlxkUiQVfe45kIY/ycdIAhHDvD4mOVWFf2kAcLqIAhyzN9lkkZyPPS/PKorbuNef8V5T3yvG5ip7EJ0FtnQB7U+gKTzGbxOdoiliPKSrrN31n1LH13ODuhE5NsstK2XdEt2Sdzi/IrrCavACzWaQ3YHZvp4ZGoS554vvEKk7I2rKsSWg1CRas9O0px4OwLOU0kvRxs/4K5XGVaeberJnn0OEZOjXEnSpLVNPynfwIMQjKsz9bQx2R6pYs4uf5Ehkv9U/H77esTU/k3RmGQBJgyuZQwbmUlywmYi69q+UNPh67MjNquds0GwaJkFMU7veidUwhVpAblSJtXS20nNZEvJuYjpy5URiGzgpmtXdfRLklHu+TJBdKbFEf9Vlwsr/czM0j8gqbUhxv75xC7sCZ4U+hm/RjSKi05LMVVYJ4IOTKI5ClKhrypjx7D0w7wZecz+0lWEz8XUzUqsa0CxQCl8ZDM5zP8uKQU9uqEA2K39vH5i61pd4z676jXlPTkvtYwdAnuAt3WtPbm1NX2t8G7wDxMDRYM0+FCW4M+pNB6UWCgE/Fv46XJdMdLhfOt/jcl83fN243YaeArpbUrDVgtWGCHno8iBpHEutYIwDdzHoEPrrH4sLZzWo1t3E3+JU/5jKEXa1N9V/2ysCfOnLY8V4IKA3WsIqWmLwc3iX+589iqIGKepQVqEdFWX+BFTyL8YD+l0c6Q4GMK+hje9Lw0EAlMLt/8YgBWZbKan444Q1T0yk77hDLk2co2vUTfk6hcC07SCY7VisAnsoaUt60ndzzH+Mj0lp0wMsetzkm6vk3sN74kIRUZYkLncrY6F25MMBGHVLSHy4yAZtFX6UIPeilx920vPSPjo
 ETgFjxXu
 rlKTuQhA8+S4wItyMu3T3uLu2GJxzbNDJ+tMKTjY7+6rXBUV9nqWqmjUo5zyhIXi6FvH1q5P2WUwY2kLDvNiHQBroPDmJljyhUlrFcBrp+bXCpcwf4+Aqil/d6Rwm6PhaivIbyHFzCcMpweQc5I9LKKCOxl7+wqM1SwsqL58V6KTWr1Ze/zyhHU+eIDn3P6sEBjg0zF5NsI5XEeymC/FhTSwKO0Azh6usJTtXSDNtDDYM8b8bWCVTePfacrG44VwRjH5F3SV1uhQuUUDROnNjbAn+Xj97LHopjmrGtx8x5qWjYEQfBUkACQoz5saQDTT4atW+lGLth7VGeIz6mgv8YGEo6z5JKEpyaPhNOoua2TQmWX3zr30XBnzCZqfIRHmwiVfNv0sBOsRAR7F98QEdbA33lvX46cM2DlUjhObjVyOBUm8zjgPCBIcX0AQhsFw7qeIdnFLLRsXcIaM0h1tQ/b2PSDrcV7fVfLoNANbK/pqN/oq80x59fMSnuvVSmo1qHtDgDG3HRwq8LMmqoPHUR9zBKraI6Srt0i+kdJ2MJjlETbIOjtUG8KZT9E3wOUwreZkTn+hkK6qCxzaNVg1O2K3Oj1Jt+wnJ2gURYRd/zHaRazntD0CL83ArEwIDLvFvQggsacsp97VvSZJlpj+Ap35lWa9WUrQ5qbx+z95tDJ2OVR4iz42ia1PGGPu7Xc70K4lMphl05lceDF/J9YRRcbwfW88GK3rVyZoF3XJEjbVzScg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sending larger patch series through Gmail SMTP has been running into
rate-limiting and delivery problems.

Update my email address in MAINTAINERS from pasha.tatashin@soleen.com
to tatashin@kernel.org.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..e4630fdf73f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14413,7 +14413,7 @@ KDUMP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
@@ -14760,7 +14760,7 @@ KEXEC
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
@@ -14771,7 +14771,7 @@ F:	kernel/kexec*
 
 KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
@@ -15516,7 +15516,7 @@ F:	scripts/livepatch/
 F:	tools/testing/selftests/livepatch/
 
 LIVE UPDATE
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
@@ -21158,7 +21158,7 @@ F:	include/trace/events/page_pool.h
 F:	net/core/page_pool.c
 
 PAGE TABLE CHECK
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Andrew Morton <akpm@linux-foundation.org>
 L:	linux-mm@kvack.org
 S:	Maintained
@@ -21547,7 +21547,7 @@ F:	Documentation/PCI/pci-error-recovery.rst
 
 PCI LIVE UPDATE
 M:	David Matlack <dmatlack@google.com>
-R:	Pasha Tatashin <pasha.tatashin@soleen.com>
+R:	Pasha Tatashin <tatashin@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
-- 
2.56.1.915.g69d5ec7298-goog


