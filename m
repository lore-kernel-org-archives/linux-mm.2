Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92147606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 12:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJTZog3c
Received: by kanga.kvack.org (Postfix)
	id B1F366B05B2; Mon, 14 Dec 2026 07:27:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD0626B05B3; Mon, 14 Dec 2026 07:27:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E61E6B05B4; Mon, 14 Dec 2026 07:27:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 80A6B6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 07:27:34 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9B53B160366
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:27:32 +0000 (UTC)
X-FDA: 85542514344.02.E128748
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id E1AD618000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:27:30 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oJTZog3c;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797251251;
	b=IMAb8XWTYSd7eVfK1kTBG8ft/1P8LzfHcdN1PvIqaPbEv3c66teSawUcFOibKY14S7VsCC
	3mNxkYS+DRjbk7i0icOr0unxVpkoy8g/Fpbwlyy5m/4G2JKqqI8DaPFVuMaUKr55LukVBc
	w3r/ZKWRzZoB6ixZvj7pLxiqJWVwyLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797251251;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=134rk8LjDx8Rc7VVPI2mrQQAZEKEV7L7CVr7SST6gdw=;
	b=7EdWlzWvatD6uZkm2LV0WvL3jdq6i+TUSzX9KQGVjpzT/RpvKIx+NMmQC3K/2bBz/YWc/5
	VXsVZkql5/GIAfj43j9JXhx6UGczbF3RT1IVGpMja8ZDPdd2UK60oVsi55N06e8Lrj1qXR
	p67axa2uGWbhwSyfJwAFKmuCAl37HEw=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oJTZog3c;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15D88605ED;
	Mon, 14 Dec 2026 12:27:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2BB1F00936;
	Mon, 14 Dec 2026 12:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251249;
	bh=134rk8LjDx8Rc7VVPI2mrQQAZEKEV7L7CVr7SST6gdw=;
	h=From:Date:Subject:To:Cc;
	b=oJTZog3cHpKSeTho5ZSYRwrXomYIqpKHutQpzQIrffyxniDvndb1CxQNADjsz89uA
	 Ga9NOGrRE51NGe0jKvrSHaNoKTIvFp55pZ+RgfZf9wR9Uxhmp86usxYYSnookbLLVF
	 mFbn8Qtl5E+peLQzlkGdPKDMkIiaWNYfKQcCL85MynC6oDSlKNdFqwcF3V2jh8OXCO
	 CfdHEUfNLejxgwjufM7EMFMLyrOoj1kEORDxgQ/VEsgF8gDs9rYhcZaKeweBD5D4mw
	 uahqZqWw0e8IWpJPwCRbG6rpFPc7R9zJ3l9fRgM0COxKOMaPMzvqoF5x6M8uUS8KJu
	 Y6t0C3Q7+UkEw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Mon, 14 Dec 2026 14:27:25 +0200
Subject: [PATCH] MAINTAINERS: add tree for execmem, secretmem and
 userfaultfd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMBAEf6Xcs0ETRdFfkT5cktWekFRy1Qql/
 26ij7PM7EKKIlC6dAsVvEVlzBXspqMwcL7DSKxMbueO1tmDmSEljmosomM+nYE9U7WfBTf5/J6
 u/Z/15R8IU8ub4VlhfOEchjalNE5pm5LJmGldvxF+0M6KAAAA
X-Change-ID: 20261214-weirdos-1ed2aa79ee3a
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 David Hildenbrand <david@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: 4ie46r81pbanbgs6kdinmhm6aascknhx
X-Rspam-User:
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E1AD618000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1797251250-350640
X-HE-Meta: U2FsdGVkX1+kDPK+9qTlgkSmIvkYj6F0k7meOZqpUf0MfSFgSrabCZwMYBUix+AhI6mF6jT5/eO1slqabBmG91qeN30jfI8Ung1QSj82nCVZPRFPNJHqqPI4OSiG/QOeD9aQP0sNRdkZMYbgUn5USrx0FzaBA5cYyTUqKin7cjyHGg6xqtvAHqAY6hakE1u2x//PaBAcA//v5dk9tnx8ocoHi0OhSZep8KoQpb8XUd28rkbT+kxYV1fqN0HTvt9ZxCJ2jsahbzS4032ieH5HU/nRGZdkfx9zN6tATIn2TCLBk5FHuserNpWFvtlbNWyLOiMSEoHfb5Gr1ohogEmrQr/UAhH72T4HmknWQrbpTZMgPlGSsKBxJlch9iD06X8dypAUvTHCXSVYdkp1WccdlzIzgToCNgtB/k2Xu0pm3EIWPiYaecUg133xX7JxPNtWhx0MSv/6Da0qV1ZBvVJgcxdwIkbuLz60t8kwDXOL4Gls8dC/7MeQlqFQoDB5f5QeykEjt8G7jmQ9EQZStP7WuC7cOS2Cgf9mXeqeU+OVYNK0iO7/iNFAXzpvfcL/UJgvQAFRoQXTk21dc7sSxI71nuJCzRry9sQlpkbf5pxurOTuTqrjCG6JoPMMOGJgQeiMYmbCiJTqqx6AuiK2fvv9p6zXvUVcey1jqxr3/Pds/RNzFp82nZ5N3pxVfU2uddbikqCYhnJpCp8+5QmvuRcHRDqe3CAiZ/QsKuseM+27FBD6dM06nVbonLXL4pXb/lis47HBMURn1WjryPI2kdC172UN8xIRDW8roYjono4XytZ8BSWlS+/4qDUzLuwo2T3XxpH5AiHJRwzOQMO71h+b/3AEOBTIfER7tjJtdLdV9hY3bYPvGGP4FCh53r08EHy887HIEGPQrmi/u8VmEkwetcf+bSvM7wXOxuys6q+zXWlXmKaUOSGxZedItjoQKgXAOjZv6z7joQzNjwZ1l6l
 SX/kqm+d
 DNp2kPb6q1LvOvPBfGlFGCpXq/a/Xk2G+E/pLYeR1pzRDUhrXcLSxZSZs2Mc3cnduvmFPkmSLIkY+wByqTIbFtN5vROAhOmjen7EMBEeCsdOFmqMmosv+JiSbf9AL1Se6XQEvm1WYFHVateVn6lD87jGZL6HS01lgj4hdxarF20CWi9xEbi1tmOFgeYH5inrXhPEVjPjPeNH+oJFngrjFxtwGRrm0oXU0Ap8axvgDTJsCEMg8XTaq6QjnDNqfmn+yRXlgzZ3PuV7FhMNvZ5SmVEPpxMtyyIllwrmL0oZwmLe01NGoBambrYHaQZph4x8Jq0mCX1xk290dGHnkL4UrXHYz/mrK3BqdKV5kiTfXVya0dfMTZekT4VVuh94oxspwlQTYmuxVRpmb4KoRzBo9DinscTSc4IuTq5bdgmWoLKn6eaH6RKvUVUccYgQBDnak2x/jwayqIx53wZ4LzQP/96gkruwAXnXZlHKS5V5PbFb87aaxYqbXZZgpfnC6f/XtctXvlxogc7rf1bSMh2a1wbkOVXYKE2hm+XtSEAJT7j61kDZXmxY8MS2Xk/71jrleHIRAvnVnT4s2Z2iSfON6Zqie/2TEPbXAr2rI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'm going to start picking patches for these components. They really don't
belong to memblock or anywhere else for that matter, but having a separate
tree per each is too much.

Let's put them all in a special tree in the mm/ namespace.

Suggested-by: David Hildenbrand <david@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Andrew,

Here's the MAINTAINERS update for the shared execmem, secretmem and
userfaultfd tree.
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b40ae4f070d0d..c35dec167c388 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17561,6 +17561,7 @@ M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/execmem.h
 F:	mm/execmem.c
 
@@ -17842,6 +17843,7 @@ M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Mike Rapoport <rppt@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	include/linux/secretmem.h
 F:	mm/secretmem.c
 
@@ -17952,6 +17954,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
+T:	git https://git.kernel.org/pub/scm/linux/kernel/git/mm/weirdos.git
 F:	Documentation/admin-guide/mm/userfaultfd.rst
 F:	include/asm-generic/pgtable_uffd.h
 F:	include/linux/userfaultfd_k.h

---
base-commit: c27a2b8918178edbb28c3ae5ed0317f10ce80295
change-id: 20261214-weirdos-1ed2aa79ee3a

--
Sincerely yours,
Mike.


