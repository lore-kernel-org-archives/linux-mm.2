Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 277AE606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 13:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFaAdpCk
Received: by kanga.kvack.org (Postfix)
	id 939976B00EF; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E9C46B05B3; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D74B6B05B4; Sat, 12 Dec 2026 08:58:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E623E6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:58:17 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4BD31404FF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:17 +0000 (UTC)
X-FDA: 85535485434.28.182D2A2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 3A9FE140005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:58:15 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HFaAdpCk;
	spf=pass (imf09.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797083895;
	b=VSNX0bk/vn0uJpXJgOfNNlQC+wdjqhJCAdQaUQOf2uoc7ZmQYPwRdv9rLz7txPYg+V9Vco
	A1Bxy+o342cLUVtShpkyZkqFxLuWsnFN9igdZCAEUqn3+iL21qcQguE/8BtQUTeTG1pnbo
	KzeeIferyGxZmy3qR/UB3rkI+Rce2j8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797083895;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GGo8H6nAOhebNcsY+Ypepss9jFKdmlzEsdkGk7IoTWo=;
	b=kOXC4l8B8jOG+PSm1CwvMbCtpYOCyMjXYvPhdGa06fLhs93D+zfF9KNKFZmee4CvzRlnJ7
	X6wRkfgZ0M+6fRRFqz4ItFxq2GbMK42RaziFouv4AS0lXuVmJBXJ1k/y8fMrCrIsst11I7
	JUlMrItMzmZMkDaXd6W2nb1avOb1dw8=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HFaAdpCk;
	spf=pass (imf09.hostedemail.com: domain of devnull+clusk.northecho.dev@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+clusk.northecho.dev@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73CAB612FE;
	Sat, 12 Dec 2026 13:58:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083894;
	b=tstroRS1yWW7USYAeDpCwkp+3Ll1g7s9KnMkSK/2SBhhTI+Uwjxa2FAW5xvLKl0rrDqs
	 hR2YaIHdgPIFTbIlFYD8z9dgrruQY6s3d0Q/cO3GWawzTmRgQE1+nSS5HkJHoJcwln6gB
	 e7iyt9LxzBuJBFOUNXi1xCoe/BVNP30NA4q2wIvh1rpTLTTMWoJTKWmFI2o7fI/fgLRzY
	 UWM0aT+pq0qxYjmHPc7FOog9sS8ZELEs3dLf3J/192bkIZRSCcoeRqgm0tY+ZnjU2uxzE
	 PWRKT5IpAnOwUWK/VAcEYkxsBW3DRl1F93kr+vEUsq1hIvubuor72+GCYI97V2Kc44w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GGo8H6nAOhebNcsY+Ypepss9jFKdmlzEsdkGk7IoTWo=;
	b=w2WbVz7jJox0kH0d2hSggyQaUaJJHUPxRJVe7WUzu3hfVTFvKmTwAwLfK2lZmKIUOeBl
	 Brm/jlmSIRQlHJshNixxdhLLZMjk9Ywui4BRRZH+eR5HHmZUSi9fyny28731Qz944glhA
	 Jsc8zksGm/D/gSW/XhEbzeEVbKLGkQCwjjh5CEdKZBBzfPm+D+jJPOTEaFBnH3lPg9o6o
	 pgkdRoVaXgSFgoufmImv82aPmR/UcxTmtLYMTXbP7nMsO9UE0QsW30h1CGgN5/YsH1pRQ
	 up+KhDo8xz48SPIzVfnS7korQida24e3ECGXFPxE3tXP7yCyomnp7mX35PVUGP6lW9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 670B71F01562;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083894;
	bh=GGo8H6nAOhebNcsY+Ypepss9jFKdmlzEsdkGk7IoTWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HFaAdpCkbRD6B4inK6GOxZgrKbq59sz63tdSF7pZ/jrGgWU78FJyKo5h76+RN68bc
	 5qbQJtoLoiYdGaLb7/FzI3NHh74xlP2ONxr7GMPoTm6vNhiw80QhGhyh1aVnWJy3xk
	 jWxtc+vUnkTofoNx6JmUlVESUT/uEua5j9wdGVW77QVEk+MZHABicuo2ofOsKG9caQ
	 LdoIel4kLXVgr4DdmBB9aj6qnavGdsg9rnabb759j6sTHHgBKjrld7+fjx5WG5zGet
	 VVbe63L/SCHSAFjhr0anm1cbM9EL6BPce+0hFUmtVE1hZEO26hIWl8JtuR62B8//My
	 GBmeWiQ4qm+KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E526452EE5;
	Sat, 12 Dec 2026 13:58:12 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 08:58:03 -0500
Subject: [PATCH RFC v4 1/3] iomap: add iomap_zero_range_killable()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-ext4-eintr-v4-1-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=4148;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=HpxsiFQnLfUnj/JFlvqWVy5Ol/U4QP4yIYaBAZ8cQbM=;
 b=k3HbQPkcAnDO8M5Xhkf0U485LpjOelyCcGi7GlAiAkOIZKRK6n+bxMrqNWeWHjt2b+SWvvzKH
 YLHxnupsarlCcbm3ldl5cke4R40EJ7X0sthxQlW/N2DzAVDC7VY8slB
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3A9FE140005
X-Stat-Signature: yrdgf8pogwo9yyjngggpkqpomkeomhxs
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797083895-212988
X-HE-Meta: U2FsdGVkX18wNA0si9OH2khqy264NdfxvNMsDQg8jOe9oWD5l7m+H6ftAqNsOnT2P9OFjKV1zjp0XxBRwt2HKCQBKH4mvDYEpioHIOij8tdl/dXQkRHCwhfXsGn9rTt1tavLt/U/0oOwT67ZJ8DRyWkT52o7avyKz6A12Vza5t834rGJ4D6QO5ijY5nfVPhxyy6jIfCcKHTcPdEmITmDcMQS/SE0QQgwTjBT8aD0id5NIKTI8Fq88A724ysyTbt98loKhwoWu7VAJ64RZHRDe/MBocUWsWi4MoitmEva3cumZg/T/kVaCLdWYpRpWkv48e7UcoPtHnFVR3UGPf05Pcw7Ou8KxSB3CVQNB4jJWVi+oULtc1E4EjQMV0Hs8vKjFz4YP0pOQMfkN5lE0Ll9hXReFokeClKsrVLHdL43+rjgyfN291IGthAa/0fMEs0+IEOP1a9AXK3i0c6GHfYdyAkxa1GaiiSLpO2pzxqbOUedCxrCNU/+Nm5cgH/KxH3dZg50ge7ehLAkJ6JeWncUxc6lJ0nOiHUWU1oxzRTCNLocwWh9CWlnVU89UKb8povBR/Yk6pptkWvOnhW0BAFgR81w/wrwVDYGrJENBWI9kO3LG9MAurcoD+YtWSYD9j0R6DT35ucrwisPEfG27KCjh8HYbog/nchLSUERNDnptloXtRHR/xvcQ5qNV+VTQYjUmfqgGsjzVDJzZForGZocSpcN4M5gzEQrdPsGS8Cy/JAZO3OynGovzb8UXFdodrhcaM7EQgK0rAlxGdbjb93IEKjgI8HebOkjcdNNjQu2egd4sDsn1U54UfdH6PHZwqsIxu9eSJfio4ZOOuod0yMT4ex0o5KBlnVBsfv6q/5dvlxS59VYlO3hbiQCHSxFg1O4MfrtIDp+8L9hnpifRtVegrVFoYARqay23yyE32ipsR+0VgZDEEvbg0vhto5qI1EGIMj15kVfGa5tAqNMhwd
 3epmfS6A
 aVxdFllDlW24s6/d5eNmNi+NQuDZnkkBeL2/1o59KGQw4BLjSyNK/PcLG1qWrJAGDDk7J7dq2NDGzKc2GYOLmbsbklnPJriXSFFS3502MU9qIOoI5QrZQ0wIaw9B+VkfCjqiNiB6jU9i0D1G4whybzxZY9K0GiupHj5ppKPRRZs4I8PVBswQk3H51E9fCMloOXE9hPHe2UpqB8BKfVH2l56F+hkKWF/2jAX3FdM3Z2xpVGooyKsydxIAESeNW3p4WKD56ytDpRGAv2DSGBwk+eXqqzJ5m74uM3jbUntVqKHZ9LUMbvn08Ddel9pVG9/lLOouBu4DK0CuSOQI2dNy21dK5MeqfDF3QKp9CPUb3uNKn89jEDv47WOKmdxQK04EIP9wcLzXEGBqffodo2quw6peWzIBylsv67navEDDnbIJbxlKVqejkRDzDUGjUr9WR7Epa9UVFsCKy0gMI3SOCFM6sGhirN+Hy4+xAHFrhI+U6hLnYt6HFGQgvszEquLtfO1VyMjdm7umE+liVGViNItA1wwJjHJGq03H//YnTCCMGGEW82jGa3m//Ig0I1bMV2Qwy2WBf0P9F6xDgjbNfpdNtLanFPAiL+8WWF8gsbMO0CMQBVCvTyXJk7AvWuF5d1Pl9GsZwAbdndZeRBmylb9VAYUyUO1+Eg44kwl4b/NLTi55oOBAPpypg9jZ05Su7YD+fEJOdsDGFpKpwTMG6aVboy62Lz2Gv3+vzPMtcWW4ONNXoZiBGw4XYMlp2AXl6uUQeuSJNWNEChA/BZXhCdy1hBzV33uJpq0OmK7OV4POZnWgPhd5UlK7F7ihVi7USPrxe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Lusk <clusk@northecho.dev>

Add a variant of iomap_zero_range() whose zeroing stops with -EINTR
when a fatal signal is pending. It sets a new iter flag,
IOMAP_KILLABLE.

No change yet: iomap_write_begin() already stops zeroing for a fatal
signal.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/iomap/buffered-io.c | 34 +++++++++++++++++++++++++++++-----
 fs/iomap/trace.h       |  3 ++-
 include/linux/iomap.h  |  4 ++++
 3 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1c..9bf7eed9b2b8 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1767,17 +1767,17 @@ iomap_fill_dirty_folios(
 }
 EXPORT_SYMBOL_GPL(iomap_fill_dirty_folios);
 
-int
-iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
-		iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private)
+static int
+__iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
+		iomap_iter_next_fn next, const struct iomap_write_ops *write_ops,
+		void *private, unsigned int flags)
 {
 	struct folio_batch fbatch;
 	struct iomap_iter iter = {
 		.inode		= inode,
 		.pos		= pos,
 		.len		= len,
-		.flags		= IOMAP_ZERO,
+		.flags		= IOMAP_ZERO | flags,
 		.private	= private,
 		.fbatch		= &fbatch,
 	};
@@ -1816,8 +1816,32 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 	}
 	return ret;
 }
+
+int
+iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
+		iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	return __iomap_zero_range(inode, pos, len, did_zero, next, write_ops,
+			private, 0);
+}
 EXPORT_SYMBOL_GPL(iomap_zero_range);
 
+/*
+ * Like iomap_zero_range(), but a fatal signal stops the zeroing with -EINTR.
+ * For callers that zero a range as large as the user makes it, such as up to
+ * an initialized size, and that can back out when the zeroing fails.
+ */
+int
+iomap_zero_range_killable(struct inode *inode, loff_t pos, loff_t len,
+		bool *did_zero, iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	return __iomap_zero_range(inode, pos, len, did_zero, next, write_ops,
+			private, IOMAP_KILLABLE);
+}
+EXPORT_SYMBOL_GPL(iomap_zero_range_killable);
+
 int
 iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
diff --git a/fs/iomap/trace.h b/fs/iomap/trace.h
index d36a77b854aa..9b7f8a8255bb 100644
--- a/fs/iomap/trace.h
+++ b/fs/iomap/trace.h
@@ -104,7 +104,8 @@ DEFINE_RANGE_EVENT(iomap_zero_iter);
 	{ IOMAP_UNSHARE,	"UNSHARE" }, \
 	{ IOMAP_DAX,		"DAX" }, \
 	{ IOMAP_ATOMIC,		"ATOMIC" }, \
-	{ IOMAP_DONTCACHE,	"DONTCACHE" }
+	{ IOMAP_DONTCACHE,	"DONTCACHE" }, \
+	{ IOMAP_KILLABLE,	"KILLABLE" }
 
 #define IOMAP_F_FLAGS_STRINGS \
 	{ IOMAP_F_NEW,		"NEW" }, \
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4f..59b76b3a5481 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -212,6 +212,7 @@ struct iomap_write_ops {
 #endif /* CONFIG_FS_DAX */
 #define IOMAP_ATOMIC		(1 << 9) /* torn-write protection */
 #define IOMAP_DONTCACHE		(1 << 10)
+#define IOMAP_KILLABLE		(1 << 11) /* zeroing stops for a fatal signal */
 
 /*
  * Return the existing mapping at pos, or reserve space starting at pos for up
@@ -454,6 +455,9 @@ unsigned int iomap_fill_dirty_folios(struct iomap_iter *iter, loff_t *start,
 int iomap_zero_range(struct inode *inode, loff_t pos, loff_t len,
 		bool *did_zero, iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);
+int iomap_zero_range_killable(struct inode *inode, loff_t pos, loff_t len,
+		bool *did_zero, iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private);
 int iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);

-- 
2.56.1



