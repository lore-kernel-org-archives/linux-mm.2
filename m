Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAF50606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fkx/zMQk
Received: by kanga.kvack.org (Postfix)
	id 16B9B6B05C8; Wed, 16 Dec 2026 23:43:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 143CC6B05C9; Wed, 16 Dec 2026 23:43:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00A726B05CA; Wed, 16 Dec 2026 23:43:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 617A96B05C8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D130EA7657
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:30 +0000 (UTC)
X-FDA: 85552231380.13.8CCFCB2
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf31.hostedemail.com (Postfix) with ESMTP id AA5C720006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:28 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="fkx/zMQk";
	spf=pass (imf31.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482608;
	b=Sx+anWaRBbVGEZ57/0x0URjTRW+Osn/bAP2RJdS0UZgHv+RDhX/UBgw4TQly8fAypbZmSf
	+Ooa1XCZwyzb8drfa20hiaMSHYTy9sUqm9+774DGXC9TQx0MCi6iUB2olA9XrOLFOoDcG6
	O0xU6xHNA/dhk/zuFpkUsPqm05fSZqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482608;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=quUn8MkbRE4TPv/A0g6+bWfnQU4CdQSes8aXd98/6to=;
	b=mb5XxsHBBQZqGzbc8HZAGdfJedB98ng/xUGDaclarkoWoOJeCETIfuLbVmSwVJvvzLwoCK
	+7vdNdmFEmqOa3xwBhPsT6SixTw782vEiLd3sHxV0Ly1k2xdwh2tf/NzdPeNCLyHHlnbMR
	OFtE0bZD0pCC5kqsl6sC4PMvAWeD9gU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="fkx/zMQk";
	spf=pass (imf31.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=quUn8MkbRE4TPv/A0g6+bWfnQU4CdQSes8aXd98/6to=;
	b=fkx/zMQkjWibgllpq3NREtdupxVyrciZucRffN5dQDkrG5YULKT8vAZ+VFsUKTC7ME2oPB
	IU3B/NrIn1ZhPZtewqwcai9zcmrdsG4SnzHqk6mRvipLC+pm3BzFmLXFkea37ykeHoNjnK
	rrm0tGaTnxxZ2QtfIcF5BhekzATj2rE=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-462-fmm3IvxQPxGBZg9KlhuRBA-1; Thu, 17 Dec 2026 04:43:26 +0000
X-MC-Unique: fmm3IvxQPxGBZg9KlhuRBA-1
X-Mimecast-MFC-AGG-ID: fmm3IvxQPxGBZg9KlhuRBA_1797482605
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3adfba9b164so210231fa.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482604; x=1798087404;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quUn8MkbRE4TPv/A0g6+bWfnQU4CdQSes8aXd98/6to=;
        b=rKdkNUa/BEIrZYyVAIrV0PI7QLZ3h7hDiFScNPWCie07mhKIfGn0jgJ9o/OdusXEtb
         zkw2RYe4sUwwDPm0r/prcVUpHdYiqjx7TRVlR0N2xmDo8t/DG+R+stqcwtWcC7/eEyVm
         49t6YNZLx0x2i9SYHA7rYPWFzMz45dLswzaKlhO6E+Ugabk0XSTwg/LBg6/+m5pj6c2V
         75H6Xol9jZoca5ov6n9meEzCBNReLFrbRQskcKDsiMn0xHsLdPLnbFbmx9G61XUnNJC9
         B8Hk+C0WhqNQuOxzwN6wKe/ij8agBAnYhQGvrWsbKW+eM8aAnzUEFC0oS6M3s8X++cUv
         cOMw==
X-Gm-Message-State: AB4q+uGwFqiI7G0METOk0PUm0l5prQ1P74BNHLWqtexxaADMQleNP0X3
	KaSK9lJ5+l6DQZwUqBtPIYMcsexDXNj1AxitMc7/ziefq+qj9QgU+KGSxAj0Mg1IaelKLlipzx0
	rCaEqnFeTxmHyY36Ddo/hOTG+R1oAi813/bDm8XxyHOYiORx90uRTEYEma7v/LBgiigGHvMv0lx
	d2s1hik1/1BsrXcGwIKJ6nHRfsZjNZErTAITi9ew==
X-Gm-Gg: AZFdTZdFOJFKLrYR0HToZqbLr+mzk50fioC9vEO89SMK73N6BUHkRipV5wQAd2cSr20
	i27yE/Iem3w945DvVF7DhydWjHQlLQyiVyE4S9Zg2v75CuZ4Z+bPI5qOTTrAqFsBwh5WeF4xe8r
	onhDcyDyfK08Aiy2SOXZP9pnOLFVFnqmaoWOJoDrPUYPRZzBDZok4k+guroptKb6ofj1FzODe8Z
	T1gziNZm0LBb7Ap5UBq0e3pv6uVjr+Cnab3aSywdxpc5v/BUWarQML2TRJmdPu6XYlhmzmfgwEj
	1v05ciWlGG0L4TCX96xhi7besGyk8zkvvyJXhptumvfUUm7CbXGQLHQhb2lHm1ganwR/Dg5h4Xn
	CHAz6XVVLsmuwVFiS6F4OaDtXbw98cR/cszZj8xUCo+7e3hwc/v4RV4Lpip0L1ZrOsMO/X2R04n
	HsjYo5
X-Received: by 2002:a05:6512:3c94:b0:5c3:5491:b73d with SMTP id 2adb3069b0e04-5c55af2b72amr124872e87.41.1797482604283;
        Wed, 16 Dec 2026 20:43:24 -0800 (PST)
X-Received: by 2002:a05:6512:3c94:b0:5c3:5491:b73d with SMTP id 2adb3069b0e04-5c55af2b72amr124845e87.41.1797482603660;
        Wed, 16 Dec 2026 20:43:23 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:23 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 15/19] drm/nouveau: serialize the copy channel users
Date: Thu, 17 Dec 2026 06:42:04 +0200
Message-ID: <20261217044208.3464597-16-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: MXNI5Mn55yh_eTPzL-zPLIt2c3GtfbXGBMmxH0JwlKk_1797482605
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3jt46a58fqff9hu6r71594e9koawrpoo
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AA5C720006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797482608-192962
X-HE-Meta: U2FsdGVkX1886E0V2smo/6jwN0bxITrBDpU3xrt2Avd+Ac+fid3Kog5hksvSLid0HbhdMHl8XrsOWtlwESNMKGDu5CSL8J6fvxjzNY+8toQnRaNQvzvVT50fEVBcwviC8+KhWy8xhJC29Tf1StBy8d6Fs1GeP1zyyiF+3P6Qte29Nn6TtS48rRIgOz6I2D5gLzHr18qkOPuDx1uV6ekyKk6baE9RpomBTwJdRlb12LovcPhbGX2mMT29m2FoCxX3zYEI0PZ4YeySA429ql0QQKtsUCy8TPvdQfnO2w6KfVT3D/sY5qgDPaIBu/Cs5nnl3Tx3P/mBCjiZe8FwOG5eZHI3jSozJaZVfXWWz+NdpwoquF7D/e1y9Rp+Z7EiSZJUibr7XpGbuAU+VaBbHPBTrSgZ1X+iCaZqzDFJ55q5onlqDX2DbuIq7wVaDr2W7FyCPfdgy+/cQaSxk0/JMB2UpaniBhpCmg1vFxpxqcAlpaYBSkMHMlOyCk2avRHy62dJAMbLaOy5oYlUKkcBqZY3Gbe/VcdEOOXHf4fiZ/DoJTRdz65ZNS2DFAyhbZaH+dKimLjRISQHT1dIa1/SLsSE9K3DRKW1IWUEQPukn9kztKD17vamCoKo3qmp5Xcxdq7HsLpH7+hiuRFq01PMJhOSv8XWbplVjzxPYgULX6Vi81TECm8iIK8m/34sTJ+1o5boFQeIL/Oq6+K/4AgznDsHiZv6Nx9yhbm3YcfKKLEvS5r8XZqnFh3sgWZFfsxe2qlKkiPqFBsLQDmtgpoQLuCFEDwW260qinFK1YB2Fxm1ZiWp1TOedZE4h/c9/FafjinVb52et9K/3oEPMEvGRUs78qSmaR3/hr4WAW47jj5qKuEmI1dY8rz4HPykyuFWqQGksTO+mEwxZ6mxYnvXAMH/yExHp3pDssgvIyzO01Kk/HsU/uQlBAZOMdWoOGoXQQesBW+D/+NkQLf6B8d1xkB
 fqoKn0Xl
 Ac9IiZ4nAVxmDO2BWL1mV0NFRkjwOV7wNhQusCtMbXVT8QWERdPwRlSh4nbVOkrOw1oDxNbf8sZDdk2QklK7HE4tJ6w5klARzMtB3+q0qQHZ9UJJ+35OfXccksIXx2WoqkLgg1oRO4KU5k4FFD1QH5WN6cgEcJM4Gzbm7qWpimFlC2B4y+z4VoCfOZ5QPdpEM2l2mSTh7zr2U2ciHck3Lp++ftPxfXuiRiIQSk1lAA7aiTj1J5mvVaefT/tRTTaFCmoUFqYCI322Sy2oUzvCdEyHReVleX09KdgDavSe3N7klU9v4BmMjwBu7iMbXdzc5EhQwar8TY3iACrDJXFHCXaLAl52htdq3GHPN1mRmFqvVZrmuqCdqSnZ7B+kaVjGZW03YCtsY6sd6aum9JllzNfhJPctuDLXiLAFl0FfHwhUHu4FCL8POBWgB4N0p1l+IsY5MzLR45L36xJdgOaWJiD7dDba3Q3lS37yBMZ6LbzBIAOdSxaR8zaPRCluexaBP2e/RLhfwqDjtUmQaHYPLA0BKV048z8ChjONq7fhNvbVovXYEHM7TpihVi+OTZUHOl+b2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The migration copy channel is shared by TTM buffer moves and the dmem
users (CPU faults in migrate_to_ram(), bulk migration and chunk
eviction). TTM serializes its own moves with cli->mutex, but the dmem
users take no lock, so they can interleave the copy and clear commands
they write to the push buffer, and the fences they emit, with each other
and with TTM moves.

Add drm->ttm.chan_lock for all users of the channel. The dmem wrappers
nouveau_dmem_copy() and nouveau_dmem_clear() take it around their
pushes, nouveau_fence_new() around the fence emit on the channel (also
when suspend idles it), and nouveau_bo_move_m2mf() around the fence
sync, the copy and the fence emit. It is never held across memory
allocation: migrate_to_ram() copies under svmm->mutex, and reclaim can
take svmm->mutex through the mmu notifier. So the fences are allocated
before taking it. Under it, nouveau_fence_sync() neither waits nor
allocates: nouveau_bo_move() has waited for the fences of the bo, and
TTM reserved the fence slot. dmem can't use cli->mutex instead, since
TTM allocates memory under it.

Fixes: 5be73b690875 ("drm/nouveau/dmem: device memory helpers for SVM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c    | 36 ++++++++++++++++------
 drivers/gpu/drm/nouveau/nouveau_dmem.c  | 41 +++++++++++++++++++++----
 drivers/gpu/drm/nouveau/nouveau_drv.h   |  9 ++++++
 drivers/gpu/drm/nouveau/nouveau_fence.c |  7 +++++
 drivers/gpu/drm/nouveau/nouveau_ttm.c   |  1 +
 5 files changed, 79 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 6dcb92575eb4..7ffbc2645502 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -954,22 +954,36 @@ nouveau_bo_move_m2mf(struct ttm_buffer_object *bo, int evict,
 			return ret;
 	}
 
+	/* Allocated here: no allocation under ttm.chan_lock. */
+	ret = nouveau_fence_create(&fence, chan);
+	if (ret)
+		return ret;
+
 	if (drm_drv_uses_atomic_modeset(drm->dev))
 		mutex_lock(&cli->mutex);
 	else
 		mutex_lock_nested(&cli->mutex, SINGLE_DEPTH_NESTING);
 
+	/*
+	 * chan is shared with the dmem migration copies. Under the lock
+	 * nouveau_fence_sync() neither waits nor allocates: nouveau_bo_move()
+	 * waited for the fences of the bo (ttm_bo_wait_ctx()), and
+	 * ttm_bo_handle_move_mem() reserved the fence slot.
+	 */
+	mutex_lock(&drm->ttm.chan_lock);
 	ret = nouveau_fence_sync(nouveau_bo(bo), chan, true, ctx->interruptible);
-	if (ret)
-		goto out_unlock;
-
-	ret = drm->ttm.move(chan, bo, bo->resource, new_reg);
-	if (ret)
-		goto out_unlock;
-
-	ret = nouveau_fence_new(&fence, chan);
-	if (ret)
+	if (!ret)
+		ret = drm->ttm.move(chan, bo, bo->resource, new_reg);
+	if (ret) {
+		mutex_unlock(&drm->ttm.chan_lock);
+		goto out_free;
+	}
+	ret = nouveau_fence_emit(fence);
+	mutex_unlock(&drm->ttm.chan_lock);
+	if (ret) {
+		nouveau_fence_unref(&fence);
 		goto out_unlock;
+	}
 
 	/* TODO: figure out a better solution here
 	 *
@@ -983,7 +997,11 @@ nouveau_bo_move_m2mf(struct ttm_buffer_object *bo, int evict,
 	ret = ttm_bo_move_accel_cleanup(bo, &fence->base, evict, false,
 					new_reg);
 	nouveau_fence_unref(&fence);
+	goto out_unlock;
 
+out_free:
+	/* Not emitted, so not yet a dma_fence to put. */
+	kfree(fence);
 out_unlock:
 	mutex_unlock(&cli->mutex);
 	return ret;
diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index eacac8055834..ec6332d7d5b3 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -75,6 +75,7 @@ struct nouveau_dmem_chunk {
 struct nouveau_dmem_migrate {
 	nouveau_migrate_copy_t copy_func;
 	nouveau_clear_page_t clear_func;
+	/* drm->ttm.chan; serialized with TTM by drm->ttm.chan_lock */
 	struct nouveau_channel *chan;
 };
 
@@ -93,6 +94,34 @@ struct nouveau_dmem_dma_info {
 	size_t size;
 };
 
+/*
+ * The fence for the copy is emitted after the lock is dropped, by
+ * nouveau_fence_new(): a TTM move queued in between only delays it.
+ */
+static int nouveau_dmem_copy(struct nouveau_drm *drm, u64 npages,
+			     enum nouveau_aper dst_aper, u64 dst_addr,
+			     enum nouveau_aper src_aper, u64 src_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->ttm.chan_lock);
+	ret = drm->dmem->migrate.copy_func(drm, npages, dst_aper, dst_addr,
+					   src_aper, src_addr);
+	mutex_unlock(&drm->ttm.chan_lock);
+	return ret;
+}
+
+static int nouveau_dmem_clear(struct nouveau_drm *drm, u32 length,
+			      enum nouveau_aper dst_aper, u64 dst_addr)
+{
+	int ret;
+
+	mutex_lock(&drm->ttm.chan_lock);
+	ret = drm->dmem->migrate.clear_func(drm, length, dst_aper, dst_addr);
+	mutex_unlock(&drm->ttm.chan_lock);
+	return ret;
+}
+
 static struct nouveau_dmem_chunk *nouveau_page_to_chunk(struct page *page)
 {
 	return container_of(page_pgmap(page), struct nouveau_dmem_chunk,
@@ -168,10 +197,10 @@ static int nouveau_dmem_copy_folio(struct nouveau_drm *drm,
 	if (dma_mapping_error(dev, dma_info->dma_addr))
 		return -EIO;
 
-	if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(sfolio),
-					 NOUVEAU_APER_HOST, dma_info->dma_addr,
-					 NOUVEAU_APER_VRAM,
-					 nouveau_dmem_page_addr(spage))) {
+	if (nouveau_dmem_copy(drm, folio_nr_pages(sfolio),
+			      NOUVEAU_APER_HOST, dma_info->dma_addr,
+			      NOUVEAU_APER_VRAM,
+			      nouveau_dmem_page_addr(spage))) {
 		dma_unmap_page(dev, dma_info->dma_addr, page_size(dpage),
 					DMA_BIDIRECTIONAL);
 		return -EIO;
@@ -764,13 +793,13 @@ static unsigned long nouveau_dmem_migrate_copy_one(struct nouveau_drm *drm,
 		dma_info->size = page_size(spage);
 		if (dma_mapping_error(dev, dma_info->dma_addr))
 			goto out_free_page;
-		if (drm->dmem->migrate.copy_func(drm, folio_nr_pages(page_folio(spage)),
+		if (nouveau_dmem_copy(drm, folio_nr_pages(page_folio(spage)),
 			NOUVEAU_APER_VRAM, paddr, NOUVEAU_APER_HOST,
 			dma_info->dma_addr))
 			goto out_dma_unmap;
 	} else {
 		dma_info->dma_addr = DMA_MAPPING_ERROR;
-		if (drm->dmem->migrate.clear_func(drm, page_size(dpage),
+		if (nouveau_dmem_clear(drm, page_size(dpage),
 			NOUVEAU_APER_VRAM, paddr))
 			goto out_free_page;
 	}
diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h b/drivers/gpu/drm/nouveau/nouveau_drv.h
index 5fc75dc750ed..25225a2bc026 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drv.h
+++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
@@ -241,6 +241,15 @@ struct nouveau_drm {
 			    struct ttm_buffer_object *,
 			    struct ttm_resource *, struct ttm_resource *);
 		struct nouveau_channel *chan;
+		/*
+		 * Serializes the users of chan, TTM buffer moves and the dmem
+		 * (SVM) migration copies: the commands they write to its push
+		 * buffer and the fences they emit (nouveau_fence_new() takes
+		 * it for chan). Taken under cli->mutex and svmm->mutex. Never
+		 * allocate memory while holding it: reclaim can take
+		 * svmm->mutex through the mmu notifier.
+		 */
+		struct mutex chan_lock;
 		struct nvif_object copy;
 		int mtrr;
 		int type_vram;
diff --git a/drivers/gpu/drm/nouveau/nouveau_fence.c b/drivers/gpu/drm/nouveau/nouveau_fence.c
index ddc4fdaecf61..3a1c11b2967f 100644
--- a/drivers/gpu/drm/nouveau/nouveau_fence.c
+++ b/drivers/gpu/drm/nouveau/nouveau_fence.c
@@ -423,13 +423,20 @@ int
 nouveau_fence_new(struct nouveau_fence **pfence,
 		  struct nouveau_channel *chan)
 {
+	struct nouveau_drm *drm = chan->cli->drm;
+	/* The TTM copy channel is shared with dmem, see ttm.chan_lock */
+	bool shared = chan == drm->ttm.chan;
 	int ret = 0;
 
 	ret = nouveau_fence_create(pfence, chan);
 	if (ret)
 		return ret;
 
+	if (shared)
+		mutex_lock(&drm->ttm.chan_lock);
 	ret = nouveau_fence_emit(*pfence);
+	if (shared)
+		mutex_unlock(&drm->ttm.chan_lock);
 	if (ret)
 		nouveau_fence_unref(pfence);
 
diff --git a/drivers/gpu/drm/nouveau/nouveau_ttm.c b/drivers/gpu/drm/nouveau/nouveau_ttm.c
index cfc0868e2dd3..556907892a4a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_ttm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_ttm.c
@@ -348,6 +348,7 @@ nouveau_ttm_init(struct nouveau_drm *drm)
 	}
 
 	mutex_init(&drm->ttm.io_reserve_mutex);
+	mutex_init(&drm->ttm.chan_lock);
 	INIT_LIST_HEAD(&drm->ttm.io_reserve_lru);
 
 	NV_INFO(drm, "VRAM: %d MiB\n", (u32)(drm->gem.vram_available >> 20));
-- 
2.55.0


