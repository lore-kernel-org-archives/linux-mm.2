Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AA9C606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 15:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DCST2LWV
Received: by kanga.kvack.org (Postfix)
	id 70F656B05C6; Sun, 29 Nov 2026 10:09:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64B256B05C7; Sun, 29 Nov 2026 10:09:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 512326B05C8; Sun, 29 Nov 2026 10:09:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2CEF26B05C6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:34 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AEE8BC0883
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:09:33 +0000 (UTC)
X-FDA: 85488490626.05.C63819A
Received: from mta1.migadu.com (out-144.mta1.migadu.com [95.215.58.144])
	by imf20.hostedemail.com (Postfix) with ESMTP id C80201C0007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:09:31 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DCST2LWV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.144 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795964972;
	b=r8wCLAKZw1o+txaawlpurIPWFMpyF9+99mB6BC+/tchyPsNAQcgrxVGCqizwgYUPU6qPzS
	8VfSnqvasAnXNJl9knCPvHyjo8xy3HgLtBWcVmuet6LGWPiF7HlXY+b3XJhvA4Is3vX+1l
	F0E9wUYrmAUVnkuuYSFInFvtDkQ+6mI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795964972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WhTgDvSOWr3Bp4xIs0jtK+SShYYOetn3DS86Bbz9ksY=;
	b=qrDpNUZr62FZd6BzGlHlOagdb0xzCoNN8f4LCZ0BW0A1/BmcE6ZCEZ+uuzZ4q/m6PO/mb/
	I4L/8cjMD0CkmldHgKE7cUQrJ0yZAF7KpggPMMz5mqK0X+MnE8fKoUJ6KwE4JzyDwaHMrr
	dZWr3TDHQhiKIz/lY846RoZ2aLoPanw=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DCST2LWV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.144 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AeroXwOiSnewwUBRqFMq6gBg0t/vzgxukveCT3NZEks=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795964970; v=1; x=1796569770;
 b=DCST2LWVgv/MZfsu4rRu2z2CjksXQdU8lnnX7G2R9GEyAtm9GDrRwxSYKpURL5hTZNe8zO9O
 REzEQlemhLyfow1IfN81gqFoNog+9h/prc2IXMh/jRD+NW7GL9YIWh6FLhEKuu1hFOhkAI6uVLU
 OHc6JCHksHDJQ/Q6uPIOvlGo=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id cd83ed35f59582bf;
	Sun, 29 Nov 2026 15:09:30 +0000
X-Mizu-Trace-ID: cd83ed35f59582bf
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	corbet@lwn.net,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	shikemeng@huaweicloud.com,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	linux-kernel@vger.kernel.org,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v7 14/14] mm, swap: skip the overcommit probe when removing xswap
Date: Sun, 29 Nov 2026 23:07:55 +0800
Message-ID: <20261129150755.191662-15-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129150755.191662-1-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C80201C0007
X-Stat-Signature: co4c3sq5ihk6x9hsujfygfcb9x6jh7do
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795964971-743908
X-HE-Meta: U2FsdGVkX1/zmHJTc/1VtkW9izvdB9sRqd74dqJ4VIhiFn7OPdYr5cR6noE99WHuUd72aQ6E6LChQkeNFxrXif3sBjDMpE+t+B/LpEHGaIj7tPh+cE+1Ya9czoiG9VKASyKTdaVefUQJ24yG6hMZj8e/ske8CeU4So2n25D2IbWXRs8Jbjee6l1+Ru5IqGsuYIO1M7Z3v8B3iXZVAGgTXAiqY5OcX8CrbZlY4U1rSbqRSV6wadHkN/MVi1DHqoCyn54Eeyc9SR/eoMncnMFIiyZG0JcufEu02aVztU2UEf3wSvrIlpTGX3oMe/r0JEzEzADnavxg0c4HItq5lJAqKifxB9pbOPSh/RdLdNrBxdv+Ru3v70Z00jCXtODaL6iJKoNahYNEfxibbl76grznPSaR8tWFqHLggZYmmSGVO5r1LUwyd5agqjeB5Mow5QQ3s8uGA3zB3g6u57NMszw9j58q0582JINKwOPXlxiAWRlnDawpL138ZEVTDQMb8SFvhH5LoiRUwrkigZ3SeBjpzlbXtp7gvDewfW5k7mdsT61i5T8T1wMs/OUD17AMLPGN99MLJ973G0qIfeXwaqRChtyG0rmnGcL6m3AerClS8Rmz6jZpOHcHQqYpnNEB9ue5ep0J3YBMLj9PCDlq2cxyE7MdpTMuorIRCyA67aI0COwUV5fcev8YSwtw85VsIdsTFkpnRVHDogZBbKBu7VZjfvdCkaPgb/JmhVKyVBoAIgww5RAG8MjLgFvahPipiq5NtoFtAaqvzPCQ03KNwOWZcgWEGAPaNQvlRXOhGSYiudhZ8tB6vfQAlaNPC0aS3DTFymIQlSR5nH5Uv4QakNJFEuL9lqgBta14BOGP4h5R9NyB7VV/hqKsN1QpujHM4sZRnmwN2aMBel+0nrXkih8vI37GFBDwW03vXEQRMmJzbl76naoW2/qk/Aryq8xcGAqzMIytmYgCEU4bGIV+daG
 C+dwMTb2
 wcRTzVhmUzVmbQP1J2fsDVnAH/pYFsiWr/Yi8Z2VJ8Syx9k1ZrtXiNHfqTjxUsPPgEsGNFqWglZw/D3bum/TkjXFu/XCQrgydaKMy1Cnljo7dWSHiVOYNThNHCldClIgBQagOlg3zInikOP+M8mXXxrRo/yVJlvsLlm0hzhdGajesx/YecnyjafkhmP1O/SglNRaTT6Ekafb3eVa5Rh940n77r5iEyek34+FkvSS1a46J6FGxBBP7qx0aJwVp7lqiZfMrz/2w6TNNsmhCU30dzeFaDehA7ww/QGI6QL9BbHzM5OZCL9ZW+LHhPD8Obfyq+jAFrBwvmzP2zIbujW4HuLsTh/kVl6xm3NfqTHS86BKr4RevitO6YBFFU8w0GaNidayw0n2GiuZJ8zSSUbunwece26tDE5uS2TjWNLVUbA3R3BbN70Y7PXh86JbI9YHrbC2DNe3T/LkdQp9eoi3fm8tfdTIHS8mRPsKeo6Xnq+z2pdfc5jDebjWFaT6sZPwUIqF6dQ8JmGWAYjw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

swap_info_remove() probes whether Committed_AS still fits under the
commit limit left after the device's pages are subtracted. An xswap
device's pages are its address space, not backing storage, but they
raised the commit limit at creation. A workload can commit into that
headroom, after which the probe refuses to destroy the device.

Skip the probe for xswap until the overcommit accounting for it is
settled. Real swap devices keep the existing protection.

Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
---
 mm/swapfile.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3a84dbd7a54c..c650db1e1159 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3667,10 +3667,17 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
  */
 static int swap_info_remove(struct swap_info_struct *p)
 {
-	if (!security_vm_enough_memory_mm(current->mm, p->pages))
-		vm_unacct_memory(p->pages);
-	else
-		return -ENOMEM;
+	/*
+	 * The device's pages are its address space, not backing storage.
+	 * The commit limit it added may have been committed against, so
+	 * skip the probe until the limit stops counting that space.
+	 */
+	if (!(p->flags & SWP_XSWAP)) {
+		if (!security_vm_enough_memory_mm(current->mm, p->pages))
+			vm_unacct_memory(p->pages);
+		else
+			return -ENOMEM;
+	}
 
 	spin_lock(&p->lock);
 	del_from_avail_list(p, true);
-- 
2.54.0


