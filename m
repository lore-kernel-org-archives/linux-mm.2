Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 403A7606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 23:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTyHtqqZ
Received: by kanga.kvack.org (Postfix)
	id 1EAEF6B05B3; Fri,  4 Dec 2026 18:46:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1276F6B05B5; Fri,  4 Dec 2026 18:46:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB9D06B05B6; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B962D6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:46:48 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 47B5640341
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:48 +0000 (UTC)
X-FDA: 85507938096.27.C9C12AC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 99ADD40011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:46:46 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BTyHtqqZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796428006;
	b=YVKclx2+gh97AfgwEOZbMdSvYHNMPhAVVCf9TvIUkn2ycjCjQHlu3HoxjXGVorRw1LTD4z
	PyAFPO5AMxRbBURTncBcL1g2M7ajx7PCMV5Xv7UIxwR7QklbtoCL5M2bngf38rurJdAIpj
	+Jj71QVLrnBJHlcTYVcOziaCyZ6aHSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796428006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xiuM/0XLqX3rqkwRQ57VTqlXiLL2cUHO7rCfQXCdwBU=;
	b=BmrNzjIhRkNv+obGH1LkbYcO9/X7WsCw87aoDZE5jVswnd/ON4OPRm6utyIZAkiH7k1GlU
	gqMofpknMiwtoXEOt9S+9X2t0iuyuDJ9Vl2bHQMqEM+gJ6MYKeKWsJlTLLN5r3wNiCOKVm
	bnmLcgpJayAAKLn3xG3fWlbiYdG22Hc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BTyHtqqZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 35E30611E0;
	Fri,  4 Dec 2026 23:46:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36421F00A07;
	Fri,  4 Dec 2026 23:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428005;
	bh=xiuM/0XLqX3rqkwRQ57VTqlXiLL2cUHO7rCfQXCdwBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTyHtqqZptNxyi/rjH53TzNYEVNVi4ti5TRn7qTMIyzOLZj9HTeSGWWW7BxRm8cIi
	 jS04dE8Z3rHnbCAMnx3/SzEYRHWvo3Xlu3oe2wPBNkrI4bnD4VnwAQh7R51zSMB967
	 Y1bpEuXLp+SC32fYByDtjy1Z7Rg60kHn4boRVYKlvql4Rr37BR62W2HCQzigvVTSl9
	 aXVxcDNswMyBl7gfHJ3sDkXg8kRpn7NHKSLiGYXIXSTZJoPQDotlnYxsLgUoLvS49i
	 iOd749hB3fIJaVMSrGZOSGjM0L5oT4TE/oGf10YW6u6IWYReW6wmuh6OtnCyAEcAEo
	 6JzIBgrGgqa2g==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 3/3] mm/damon/api: clarify node_eligible_mem_bp is access pattern-eligible
Date: Fri,  4 Dec 2026 15:46:35 -0800
Message-ID: <20261204234637.93274-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204234637.93274-1-sj@kernel.org>
References: <20261204234637.93274-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qdbr9oyaf36oqo1gwcfsdussej8swqsi
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 99ADD40011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796428006-634851
X-HE-Meta: U2FsdGVkX19i1yllr6kLNvKSOi03mwkDk/poyuucZe6uI9ZCNxeeLMioZdIwqLVkDQhfSBs8BkoA9sXGhPz2o/deCe7PslEPOfhKsM2XxOWvpsBVMLrrwYk6XjPujqHK/zaAUCtqX6vanUMQSRjIs729fd8+mbECRp1XJBtSv33VjLheSJM6wMx9CUPqLphPsuVYyTqSEZciKoLf26cMwFD6XMVbOjdvtmUrPvNsPthfR6RxsQX6NP8Juq6sE+emFr4fzzSUyaHWNRTGqP8Bma8KzK9tvse9V8GjqNlcpm+JEszrySueZ3kBUOwWcvfi6H/aY8hsVvuKKANvG0B1VxnkF9DuUiJ2+Gz3YQRXzpTyfMqVWtSMnhswTf0DJyDSxSgxTlToi6RKmWySUESdWSrA4N4xg7zlKNfjSInpfaKZmDcw5YYJXxiNzUtM3sn0NskNbrPKWnjG8+yOGmyBrofAXH5N1YcR3jEpKCpmm+kcfH11Y28JgkLBp/cEFZ5gOFB00O3ZPqUjXbxaPYboGiZ7KiGhtb055H5+6ZLE49ypK23zhGRRIo/iroQ5RTvBFgLDvNK+P0Eg3G4UQRfIJ5H0VZYqRqjx64D2eeO3FoTAiQxTMRFd/SiR11RfaJhVG0ojK3P3xcHIp7oXHsgPkc1lnZEQSfxjxqdZh1cGsx34gAby+ZvKD/x6phggTDTN28VpUGuN0347ygfscYpLEJgQsyNIvscaxJWWCAwixDdSlDzvhVOOFijUYAnZaXbK+LMRcBMmm1ppJVseN8U8sdcdY5BTXt406YloR/247szq3agBUhN/d5UCwBBHPAhGY1AbaEPvgrBpD7A9tdoNBzQ6qvMz7SuB6EnH3CNpcDuUSRPNKdO91Db0jxRrCaBZKZKZMdKYGNmbJsSmLi8lYBJ1ctsD9cQp3/qYY6t1QGPFLmOX6bwhf2jWl4hyoE2saE3uXVYDHtSLFjWRLD/
 m+ZuWyr6
 zkqMY8dA4JN/xUar7M6Gfeo/uD6qTecin33O17mrWiCjfAkPQOZSG8rqrFBdk+Bqvt2WjxTw0tLqntssVQD68a9SfBY6hevgL/cBEveMvnI7VK2fH5OVuYxNQmj97FRjfb9yDJU0pgDhltPImLL6EWrDHD+CHolVOmWmgZjgfMVH5Y/y3TOY+TzmjcQDzumb3tYI7rtLRQlp256zjnY4wLVAeLga+9iku3MBle11aXXVPId+sERZ3pOduySrAL9N2jMPDfqVi2it412k/E+8gXuR1nN3o3ypt5KYcBXmtGIUaFPLds0F/PG2eQnuDeBg1X1pjIa0GnhXCdrLD/b7z4kTjD78lFptjCXnXB8iNuc7S8pCwljFgrnuF37j+mh9Dg3kl03Lkk70D9+AYUo/qnOublukERTLvv5VtjUepDHAlOCU/15Eyi9bpk3V0i6jyisozUO1F8sFY7HnEYxm4xmrNs4HvvGhzXn89mbf/fcYyYV5wSzjv8vNbyyVw80xzWZLtu5aKkKP3Zlo3bfyhu2uTdx/rF8EdlOCI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The node_eligible_mem_bp is for memory that is eligible by the
damos_access_pattern.  It doesn’t count DAMOS core filters.  Its name
and the kernel-doc comment are not quite clear about that.  Update the
kernel-doc to make it clearer.

Signed-off-by: SJ Park <sj@kernel.org>
---
 include/linux/damon.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99f57add0106..99ae4a05ee05 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -149,8 +149,9 @@ enum damos_action {
  * @DAMOS_QUOTA_NODE_MEMCG_FREE_BP:	MemFree ratio of a node for a cgroup.
  * @DAMOS_QUOTA_ACTIVE_MEM_BP:		Active to total LRU memory ratio.
  * @DAMOS_QUOTA_INACTIVE_MEM_BP:	Inactive to total LRU memory ratio.
- * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme-eligible memory ratio of a
- *					node in basis points (0-10000).
+ * @DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:	Scheme access pattern-eligible memory
+ *					ratio of a node in basis points
+ *					(0-10000).
  * @DAMOS_QUOTA_HUGEPAGE_MEM_BP:	Huge page to total used memory ratio.
  */
 enum damos_quota_goal_metric {
-- 
2.47.3

