Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E94F0606A69C
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxFhe4n5
Received: by kanga.kvack.org (Postfix)
	id 567076B05B2; Wed, 30 Dec 2026 13:53:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 519286B05B3; Wed, 30 Dec 2026 13:53:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42E726B05B4; Wed, 30 Dec 2026 13:53:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1CDDC6B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:53:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 79AB8120192
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:31 +0000 (UTC)
X-FDA: 85601547822.24.80085DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id DFF414000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxFhe4n5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798656810;
	b=RPMLgQ1oEgczT0PVd6sqTWMT5UECzW2QoxwDSilNj6GLKVCmkcZdTaoNDvs+Huno9jaMEf
	APeGXFbXC+KdaY8PBALjIyB7lTsNbiBWa+AGji21DvJQ6RU/bCjfbivKi9y//tCtU0bFm0
	h8itCevS9sFHgJ9yHbXdZ68EgFyqcB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798656810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f/a0GvPFpNxLtOqAz3NIZlOQZtokHDo590QSGEB9UPc=;
	b=g7r89v3iJW30viCWMNHvJgWeT86NYfXID0qUaur1aq8+bUGwCwZIxTcWxO4DnIAAGNyTe8
	mM6pJPO94DkNoqTA8MWLxmPABY1Nisc5icwUAjtmtRH/sc+En3rbtDDpNjdxfGt5RIv1OX
	fO+Csjje7AW3xlpRghlTDgLyQkatkgk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cxFhe4n5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B89F619E4;
	Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770E51F000E4;
	Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656809;
	bh=f/a0GvPFpNxLtOqAz3NIZlOQZtokHDo590QSGEB9UPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxFhe4n5ZxREaiEkw0TgPbXZi/mXj3FuqMXxdOQr3KHBKoTzXfrDg7klM559pIzr7
	 UBAzOjYpdJ5boWhJPGbJtiZcheewpku8lY/vd4USeiNxQJRUGxBzBuHr342rts67XG
	 sRRjaeUDZN/2+AckfpK9Ok7++YQcIFcd5s6X/7zfPxnA1cWrRZpR215tNhKJuZ7SZ/
	 rlDu2h9y+NeU1TSCphtowayu46NiWiL7KRTQK+eIDtJB2eDeLhJOgRGFZY1qdez2Hi
	 v7AU4MOHUOTA/m+cWsQK64DEe6JSQhPSZpZamFVIr50Jg435BRJRA0K74xibDwP9/O
	 ZYNMvbiL1qsUA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 1/3] kho: read 64-bit subtree properties with get_unaligned()
Date: Wed, 30 Dec 2026 13:53:23 -0500
Message-ID: <20261230185325.3308678-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: d4brucco3b3xqnmouawbphmmxg9b9xkx
X-Rspamd-Queue-Id: DFF414000C
X-HE-Tag: 1798656809-233740
X-HE-Meta: U2FsdGVkX1/9e00azi8HXFgvAqI9u3/Sir/Rj6dKk1bcnsP/exR0prz17HE1WN7IUU8LqWnPswgOpGDIYGxU20pEg/y2GVwrJzZ5eTVW4zjn1hi4CjmR6pDWT0h/pB9HyY53za6GZQO2OIBiea1SPlf4y81NGxprT/Xbsas/VHz4Dr6S2h6EhoG767vH6TYoR7XZBLsiRAZTNll6kH/G2gVSka4U2Yrd+wjxF19zs9M6GxtatizSVQrK1JQosSRTSBxTBtDJQV0t0z+WkezSebKnNiZJWgHEpySQZgpRcNBqpQ9XoI7WON4bLpVY81z5teZZREbL6oDZctPwMJh+HKEqKO94Ld6B18Sy+nsNtTcWqot7GXFMDaswX80U0tNhb4uFjqMMEgcUJG/ToP19srXOaGz3IaJPRMsc2OAKjFIxp9UMFynWG4b41JWfSSTqhMs4TcbO2/oxM5LezI3kw7cKsZq2SsiBYtKlyDuZQ0T90nlSjfkEWTqUTZRORE0XbpiwrGpOpN1luqI06kM6DADAGWNQ2Zu7hwOzHVEXp0EvvA0b2XsBpMe6yFmGxPMb0AXc+AFaRM7i1xdyyoDV30RbE5q4pBhayP9EFiM2pqiSYhEsT6eZHOxptfTJeGuCFB85yr9KP4/QhSjwsyYhlAqLSVMm6JudVF9m6As2gYcoR1DsP5g4CWC9Nlt9M/rFkRYGJnO8icRZOh3NaIxxqNii3ga3qQBmthWWO0b7AbvP2kI3DJ9UJC297RkPmqwlAo0hZLNYmigormyPN0l6BCd2FafsUZBUuBvSRm3AN1YoqTKCRJOA0qLyPSR00gzVKUlN9LJxyIye3mnV0jAXwoVUrAKQijQLh5R8c2+nUNkJZFnDYnw/1kIyNgL+eZIFx/zFVs33L4tjn3n6NKf7SRYTy4BAqhlnGeZrVxw0uKyzNYZObWoqKijVQfARN357D5WxZApt1zaKSoyWwjJ
 N6qbEP71
 ca0qUn1V8q3qZo5GZfJzKexXtWUrXRJXG2/vmaU7EJTxXJKGyz9XpKR7CrqrXyg6z9yztoxYZRS9To2on/XuTyo1WyYdOkS9dPb4lLtJaYNNS+GZ6gWzMtp7tu+knbsX14Ht6PCw148U+r3h/keFG4qBchZTL6mUVxyelUNs6wEj+zukMehWLF0cvM095Zicl3YAtOoK2veR2CWQcnrSObh6j9CuWtmPXj6foyveBtwNl7iCivLh+p3SnI7nTXo5lXayZl7reNFRop3tD8XwrAEjNmYo695NlNLvSMY4cnGwaIKHmiG3Xbp9EiffPUZatRE9xSZnfvWVek0+e1iZMxx73RrGiBEqX3BTFF5mzhob7/2Riv2oWKAcszDxdElX3qlZ+IZETiibch3QeWVgrBpZstaGn37vrh/ua3yFxTNa2l3mOWOkLNM/Mw1e8A/xqnxvZi4mpLIwR8CWzAgG3oZSWLDH5GdsPdqRlNWin+Y63TE3Ecot/3eXpMkhp93kmhb4l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FDT guarantees only four-byte alignment for property values. The
preserved-data and blob-size properties each have a 12-byte header
and an eight-byte value. Their values are 20 bytes apart, so one is
always misaligned for a u64 load.

A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
load in kho_retrieve_subtree(). The same access can fault on machines
that require naturally aligned loads.

Use get_unaligned() to read both properties and to compare the saved
address in kho_remove_subtree().

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..0c7dd2e9dbb9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
 		if (!val || len != sizeof(phys_addr_t))
 			continue;
 
-		if ((phys_addr_t)*val == target_phys) {
+		if ((phys_addr_t)get_unaligned(val) == target_phys) {
 			fdt_del_node(root_fdt, off);
 			kho_debugfs_blob_remove(&kho_out.dbg, blob);
 			break;
@@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	if (!val || len != sizeof(*val))
 		return -EINVAL;
 
-	*phys = (phys_addr_t)*val;
+	*phys = (phys_addr_t)get_unaligned(val);
 
 	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
 	if (!val || len != sizeof(*val)) {
@@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	}
 
 	if (size)
-		*size = (size_t)*val;
+		*size = (size_t)get_unaligned(val);
 
 	return 0;
 }

