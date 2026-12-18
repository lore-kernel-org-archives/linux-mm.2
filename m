Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1773606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 21:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iA/xHGHZ
Received: by kanga.kvack.org (Postfix)
	id 531AA6B05BE; Fri, 18 Dec 2026 16:47:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5087E6B05C4; Fri, 18 Dec 2026 16:47:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F71C6B05C3; Fri, 18 Dec 2026 16:47:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC6CB6B05C2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:47:11 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 360B3408B6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:11 +0000 (UTC)
X-FDA: 85558439862.26.5997EA6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf25.hostedemail.com (Postfix) with ESMTP id 094ACA0012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:47:08 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="iA/xHGHZ";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797630429;
	b=7lONLn8LzAz0ZMhjMoVUO6cA3sSZZy8cU2vtsHL/CSYcZSSHlWtvpSuD8Hp88PeXvAfA0/
	5YO1gigcYWakEAT0rFxFVsh15wBHyl49RfID2Qn+TnzS4hzTYVopYdQI+bauIMHdUyuwEj
	EGKoGy60TB1ebsppCIOM3SNmyFBpZ0c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797630429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XNFIBjFCTCXGnDN09Vi6zHVvUuiywuLmYJl2jyAOAjg=;
	b=05oPDP0d8R3BxECZ4dygYq36zOGzUqTsRgjILlaokjfm8W1li2g6/BrkSWRrBgESRGJoE7
	Q63RoMcT5iLiyPVLewA9rUw7mkOVoQfhuDx9zZOW6Ncz1nGDJMN5X4xc6UX2+6aCVwlGlx
	2j8T2oXEKSzk4hI+RKFCaJtYHSpSy+I=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="iA/xHGHZ";
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf25.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=stuart.summers@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630429; x=1829166429;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XNFIBjFCTCXGnDN09Vi6zHVvUuiywuLmYJl2jyAOAjg=;
  b=iA/xHGHZJsi/QgcF0bo0ExrBY3vknPPOr9RTSqVggVPi+SX6aEjiBztr
   LXFhegNMeOeKCuHzhWapVAKUAUlxt/p77+sf0VWn2hzKQ07Cm+xVdNrYr
   d4/mhaVi2ay5HQn5Oi34HeVI6g7JWtFB2uHdwshgrv3HOBHLpGLr/iL7i
   /06R+TbQN8t6eTzzNeNMQrbN9sac+Q6FmqF0Kg7zOTF7qEDhzg/awNxYE
   vDau2L3Jwd/ayKau3KC/z1RImE6fWGW3+cmZdNnCoSJgUZO4C7XuP0R+4
   da2svSRieytX3S8PIkN6d9e027kUFvrvYs0hRt0/dvz9K8oP/qH6QQfzF
   w==;
X-CSE-ConnectionGUID: 5NMzZ7xQT7mA8Z9c317tjg==
X-CSE-MsgGUID: mIX8LXqGS6mLAxGL3isB0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670393"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670393"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:05 -0800
X-CSE-ConnectionGUID: 4MLAPnJXQ8e1eU6+vMtx3g==
X-CSE-MsgGUID: ZVXdtb2jQbqPJ4Pghn2k1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029612"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:05 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	leonro@nvidia.com,
	logang@deltatee.com,
	jgg@ziepe.ca,
	lukas@wunner.de,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client DMA mask
Date: Fri, 18 Dec 2026 21:47:05 +0000
Message-ID: <20261218214701.316110-10-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 094ACA0012
X-Stat-Signature: ikizyimwhycoeohd83f64ze8xaknrpi5
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797630428-638830
X-HE-Meta: U2FsdGVkX19myFvhFd+8aZ01CcR/f1rNeHXcwM+5JptuiWC3TrWxog3LTZ7BkSXkLrsC7FuoHRYvz46ybHdNd2lud3/nVTfk8Wx2072uUvso4U4JPLluqNCuNnHGIFSomxa3IhH99Q65aJpYz7ZcLMOYOE1vvM7Z4WPiGj/3mzXyq0nmk70NI98ixtxlp10UxnZJ96ZF002UT07zFFBeBf1qZv8/wWbJd9LBjLW4UkXW0NsSc8rzHJ1WwzW8d+GvxjZFQMcqnZbGFh/zo1zrs40XyLHMofRQYFA8w0wfzakytUrJtevO7kwy+FSAT3xpUV2dq6jI/gxfxpwQPvB6ij/tTsJwqKzYh+BD6LKvzywAgthWXFkjUj3Uprp3QpTWpxVxkVU/xSTDXyMZEzgkl0Ls/S8flhv3WG0z2BucgTb94wbVtb8L6yhRYjoDnaXmBlWeYWfhRkt4b4Dvo9HOCV9WfuuxanZnZ/A8aA3U/wc88iGOa/dqO6SVm2p+fXeQS8dMJX9L5F3DeOgxWdNBTDDMAPy+JmXv46CWjnGeteNRviCggdXIH2lEYOXCuVjWY1kLvatbvYptov0mB3s7BTDYZsmU0i/sSgyd9T4YNW/rHgr/RYSf+NVwNTqKPXWLY42h+HX+EuJDwGs1s1UmS3oyt60DTdM2UIgVTSEtMjU8HwpQ5XQnJ7aMk4ElN0lL51ghLEPg7GJyrgJVIIgc0HYvVa41+/4lVGfrcihU4xY4zRpLZ966VVn1rYmuQVE4ioQkj3vhdH5V06ajVERJ6xVwhXUVp1ayIwJ/GpS6EDeUtmAKdp38COoF9Wp3JW0XvwPl9qz+ChvysKRIiLtBy2OYmcUUY31sRWQ42QWcWH2BLzr60MIXY6o3AHv35OltJNIZ37LvXD0ZBh5VW/+otSO1MBnc6NI1GnYWsT0hI66elqCGj0A4fx0NEpzbNys7IzDje6mqPhYqc4Q3LlB
 +n/7XLYb
 SgtqQDHucmraZVl/1hysxmD7oSbqqlpuHWszFCT0OWjx59tLBRuwT8Syo56C3ZnyjaIyBXpiM3YP71uTq8JHXTz5U8XYotV0JaCS3CKzp6s7RVTtb5jwHKQ2jtgRo4EWlXMmJDRI5/t8Gta60ZJHHA/Bs96miwKS32wFpO5qtPt9BcsZzbR7Dz3DxadHb6tKjL/EH9mx1coZsR61VDlIIDNiS3ecXqQly3jDewrFMKWwWHZNU9JDB76e/A3BZCHxUo05yyNtZFQIXvshdi/Qlzwy2FIzU1VTk2aZ7MHFftH9uEoushYXWVL+6tSesDkypzmXOs90ozpU96KF/Q1tTzK/hkdM/AnAwvMxyJaB2Ithnc2xzux0ckbnqlTlJa+Oa/KYd65g1Vs7g9UuXb3VakQ3g7xhk0cm4Aw9Bk+FXkvkLmc2zapRYCVIvne+/4F4OFdTz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
with no IOVA allocation or dma_capable() check. A client with a DMA mask
narrower than the provider's BAR bus address is handed an address it cannot
reach, and silently truncates it.

Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width
requested.

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
v2:
 - Move the calculation up to pci_p2pdma_map_type() to prevent clients
   from attempting to map.
 - Drop bus_dma_limit check.
---
 drivers/pci/p2pdma.c       | 11 ++++++++++-
 include/linux/pci-p2pdma.h |  2 ++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 9e6e22542a92..a6558bbaef73 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
 		p2p->mem[i].owner = &pdev->dev;
 		p2p->mem[i].bus_offset =
 			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
+		p2p->mem[i].bus_end =
+			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;
 	}
 
 	ret = devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);
@@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struct p2pdma_provider *provider,
 	rcu_read_unlock();
 
 	if (type == PCI_P2PDMA_MAP_UNKNOWN)
-		return calc_map_type_and_dist(pdev, client, &dist, true);
+		type = calc_map_type_and_dist(pdev, client, &dist, true);
+
+	if (type == PCI_P2PDMA_MAP_BUS_ADDR &&
+	    provider->bus_end > dma_get_mask(dev)) {
+		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within its DMA mask\n",
+			provider->bus_end, pci_name(pdev));
+		return PCI_P2PDMA_MAP_NOT_SUPPORTED;
+	}
 
 	return type;
 }
diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
index 873de20a2247..58f2d1ce936e 100644
--- a/include/linux/pci-p2pdma.h
+++ b/include/linux/pci-p2pdma.h
@@ -22,10 +22,12 @@ struct scatterlist;
  * A p2pdma provider is a range of MMIO address space available to the CPU.
  * @owner: Device to which this provider belongs.
  * @bus_offset: Bus offset for p2p communication.
+ * @bus_end: Last bus address of the BAR backing this provider.
  */
 struct p2pdma_provider {
 	struct device *owner;
 	u64 bus_offset;
+	u64 bus_end;
 };
 
 enum pci_p2pdma_map_type {
-- 
2.43.0


