Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB1AB606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKnikP0f
Received: by kanga.kvack.org (Postfix)
	id 2D3726B05B5; Wed, 23 Dec 2026 17:51:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2AB576B05B6; Wed, 23 Dec 2026 17:51:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 14C446B05B7; Wed, 23 Dec 2026 17:51:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B82C86B05B5
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:37 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1A911A0938
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:37 +0000 (UTC)
X-FDA: 85576746234.20.A3D2BBD
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	by imf30.hostedemail.com (Postfix) with ESMTP id 475D080003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:35 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZKnikP0f;
	spf=pass (imf30.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.176 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066295;
	b=vXpgXsUrSde6IbARD+wWnT3d0rj0Ay1C0MwReN70Fs2qmnfiPY/vbh2E5mqDTNjS2T84WR
	crFFhqfHzQYI+Nqt6iWQxDL6DpWCdxL6IPfGYR18uaDzILVK3E599d+D0Al/VBttGFS53P
	zfBawngCgBxO88TmnyipQ5DsHn7jlLA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
	b=IAl/udU0av6TvkW7iLIJPsyCnORwc+rm+8W4puGESPinlOS4nMNq6VvabLuKUpj8gvm2HP
	ToEUEc3trbWNRMOtuHwasnRGafr6CsWN51gE8FCdl+S39Z6RFCQI+BP6uiEjk1atXCkcJs
	57dHCOACzfbmdWnfzpun1PGUOzBGlj4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZKnikP0f;
	spf=pass (imf30.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.176 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953962ef897so222488985a.2
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066294; x=1798671094; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=ZKnikP0f5MRJSJTxhy0+e0vhVHhDhjt7vntfSbZWkleVxc/zJAdwIYxiwIuWHSjD2D
         VP/Jwxw3B08AaVS+aJlGvWyNbN5kLi4k28/OxGENLVfHx460g8KjorX+QkDf4g/WHTJ6
         QdwRM1mxVm/lfwbzAzOQWQ3heBLOb6xtUA7QCLHy0JmpWRcIcGMkGdZJRXLcvGYnzP2G
         hK8A21vcCbQ6F0Z/sdgdX6cCNndPqmLdiV+MWpzWqvAaTbgdshKLGdtdiVi7xKqGvr4n
         X631UzzY78mTyB2ITRsC6zAoSZHmjflgQqndDA7L4clN9f5SdXR9TiaI/eRhxkfUoTjv
         Pk+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066294; x=1798671094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=IzJ63shrZde9STSm+dvYa/pNded3Zp3jx8lD/iMLUg/7TJx8Vo+AIG++wHF4jjTYil
         aU4p6+jKB46SkTI9dlPyO1D6dBRnK9bCmYEHDHy2mBfpAeVyr89+gAaIFnGhWCgMAq0c
         Odic5L9hSZLoybuobB2EsqIYHp7uq+o1SojSmDFHAGddh3Sp3sXxnhNFjcKlpb45C00k
         BtBZCZ8cQkMAlIelueqK04y2ZWgH2dHr01RNjv6gZLLo8miHhUlP75r5DIOyuYl8vsFj
         zm5LTA+eb9CEoOz5m2ERbIzXY5caSCRcd9a1eoj3B523xU5J9k+09kDMXCa7Dx2t9oR0
         K+6g==
X-Forwarded-Encrypted: i=1; AL+hErHTeDQrOfsJ2sqiwcv6631/uZ3i0gvOkrCHLgZW7+tRes4Y9n3tf1eVd+G6wO+HRjOaOWjRJvQvIA==@kvack.org
X-Gm-Message-State: AB4q+uFms0vG1bB7b6Ew3hkuoXqlJtQ/tjy5qBfO3WrEKuk68sFEMVCn
	XlaIYsOMzbsorpkNZqV0t4YFJvN2kizq6ZeoKITAbKf0V+k0jCxp7Y1I
X-Gm-Gg: AZFdTZcwXje9qb13P1MW3m+CT30c4QcuKFETT5SwKmtsOEP14r+oET9yDYI+dvrk7jC
	ac6eo6qAmx6sRhxW4yEcuztSjtfPSX8stwUVFVP6RxZh+1tdmJyxLZzgQ5ll8kYjphx2NzeGcaz
	63e5iBlGbPnBbUfhWCLNUNGYW8aYdCwNRSuojLw+sqCklT6f0oTHCoSRHrB7DGtYmq94jCykslv
	E5M8nJRUHkLDh+tZgyN28OQBnHPfvnBtm+dwHVpnDCxjKXso/HcKcTiFLAz3yj6fT43i/7ioY6S
	hgRvkF+RL2cnckXC8v8q0taIAWohdFbOIHSYrjIY93fX/W7qdiWINLtm75hyA9pSdcQNXLGw+/X
	DRl7YeFgUJsDKutf9qlKLCqnwrhaW2I39o9oGhOzJvLgxGpfgduazX1AZSzlKCNGERsGgSelXDE
	tqfL6ulNGPUMZntRBAg5hYf2WTy5LfEPIJeUO/kT8K3L1Y01IdLwoQy35FKq5PfHHbo0NfwxY9Y
	uRyuMRNsoDd9VZnw6o3I2tHI4gYMLPDB51cJi2QVKw2YHmGNwjDlxgqEjqmSjXqRsZxTCzJKYG7
	GrAlJPDnyCnpujYPClY2NFlFLy3KK2/1wol1bRQeF0nZn2kCidV7xYR10PphSn44VRt46i+PJd2
	+W4JvB8tYC0VkOKrUQeQdrTW1qA==
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr1273884985a.81.1798066294446;
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924842dca1dsm97576986d6.29.2026.12.23.14.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 04/10] nilfs2: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:15 +0300
Message-ID: <20261223225121.304-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8uwwzk8eyijws8oc98r6iz3nwp3i5npp
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 475D080003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798066295-399711
X-HE-Meta: U2FsdGVkX1/hoE07aa2m/7oNhX7mQUXTZ9lUg2T88B2XGjy/PMKsD/XcKXj22z3JlXg7HCz9+6dXmwb5EGrSzGqJz3nEvcCsrWI8m0kSS3hde7dXuCIprbZffTHqRpYALOkiSGgt83pqw1RPrPtVR9uTj3BHfqd55xPeWbESbVOOhOf08IoYMmEiavNR5IvmYm1cYwxGDNmJyQxqazr3tniwRGm5OI5ys312kAL5heaE5U0fayA4Vjd6386or1PKtxxBDT+y4UFSZZbYfRiCOg4CWsNmD4YikWUTSOmbugWF95Tcef7dHhZa9pNh/xmWIOXx4MLKJoXIHII8S6AxRadeYpAW62VlLR2ePna1gBBT22aLSB1KiX4ZXzFJ+saYPC5lEFT5p2aHVRvgnneozzdVuXMK/DtByGFc4gwFTQ9iRw6wvvgwW3g0+RX1ZJ6t/yWSVhBoHx01Htb8FVCfhb4UQCnLSrpqfXBNIjZd6fkGRTeZLwtQE7cYUoBdqZr7NApKNjPLt1oXHht44dhGkTaY5cO/jqoI7FzoiF3TtvTZnxLR4rg55Bgh4igd3E9k45OuBVIfEfga5QWfaSiLRokf4F6c2vGVKoUamkWJChOqqYlmDIBRxrCngcM/KV8Bl1y7DCl1llLPut1qGOw0/OCJSeOECY0rT3s6PKb6ZriWsB22PIJtvoOUZGPtiv6aG76Xvadr2ryaJrt+HsVad6RiU8xf5j9g+ZEo9FPt+qc8tyC6XSJ4LOPchCjqh0rEl6XlMCL9vGP7bDYBmDXdTx2o/0wRN03w6RwMvu3vH+JoJwp0qFv44NNd+f6ffTUG4CaOM37MtZLZoo+45S2nQD3IJoeE+ete2TpfU+Qh2r4jg4Uof5VyTExI9RD0pYdE0tNtsjbA4dqgTgrYuEC0nojYbNXy/orFUgaCdf3QPgeQRhFiZYyOoloaY6ZCqJqAH7o4q85Kj8x2wvS+0Sm
 wsDqrAXO
 eOtLRwaVGEBD/0spGnHPyquQ0nNtjZu/hVv/Je79JFsJYDAjFsxU0+IHOA3Jl+duNgnRRh4TKQ65LHJ88L2ZgkVZuU2foH5ou+n++ejzqw0xVSiQi9sTf4TYgA5VefCBwb6AEOwcL3vq4jdX+5wNIGLbRGxAnk1eNYLi0Yp4EItb5otHlFKFMCsB1bamrqr2Ml95lbfqXVkSYoogRwoASjTrubHWmHeNU4H+sVsyXRvqop4uX58/HhmHLrBkwBmpl0C7g2c8Qo/iXkeWWSHJqEa4PMA99hayglWlGLeAHaLX8OmECrNKTL5dFNXW4rZccTzZhdq8wY9rKiZHZESdvbI0koB6yFgphbsbOMIDAZ3Wg33nfHJD/SsPWOjzXLFR9HEBUUHavJPeRv5lkxwAJ50Y64BwSthztBmrVEEruviwPyHcp0lV4niDXrucSFg+INFMy5RHUIGkjg9fgs/mRtO57Tbi7fzxs5x1tfyLPcPJpWUz0JX1/5Jn/6tzxn8jCYhTEcVSCeI34uQfUOn1TOPc+HTsg37TJkN5rABNR9QeWBM8Z7WV4wOmBr5Tu6x8FrTIGT2oXZ7eEnHmdWcY4/BUt7giiJQgsBDSRZaEI2xL6s3OUI0p8lPqsQ34W0OroqmTyMUYMBV5pgsSZrE1xtFmZs68dGQ9PBtM196MILTW91VtywltECqQ2azwMRulA3nsx8EYX6EbW9nogI8C/G6EoTkmL9Hs7RfI8uJk6rxropJvaDwy6TIUTBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nilfs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 30e2ffc13a33..cfb51aeed3e4 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0


