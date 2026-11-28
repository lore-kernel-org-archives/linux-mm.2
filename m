Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B354606A325
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyD0gjjR
Received: by kanga.kvack.org (Postfix)
	id C05946B05B3; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDC9B6B05B6; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA2836B05B7; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 84BFC6B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:30:10 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1516B807B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:10 +0000 (UTC)
X-FDA: 85485972180.03.9B470F6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 81D37C000E
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:30:08 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hyD0gjjR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795905008;
	b=jZA9k5Oz56rV/X2iBLDYI/iB0zwjvTWqOcbmEGpfNE79D54RFMCS2OdGsMExJ4u4MtNzNT
	5/5I9wDOeGJrzH8fGFU5z69EYByOTo8KEzQxZAhke2S2DrQJxC4Ysc5VYQ6/yhyfT89QJ5
	hBsrMnWgZSeuD4QqaRKop+qKiaXFH4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795905008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ql3pkESod8ZlloJ7yOm3r9fSZu/rPM8DIYfBuzD0abA=;
	b=G6IenRro/+YkeT6qLA+shCV+rJNRHJpsAE3P4xxXSikd6vg37PXy5X0RZr6avQF09JTnCZ
	jRzPAolAIqlGYbSpeKw2ZyGw/XQuC21+C70/gxLph+0oIpnv7msYRTwHIRVovCzLGOhXsL
	Hv+EUjJLoRNmcfREgGQh9mE+mc172OE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hyD0gjjR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B145F4347C;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0A01F00897;
	Sat, 28 Nov 2026 22:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905007;
	bh=Ql3pkESod8ZlloJ7yOm3r9fSZu/rPM8DIYfBuzD0abA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyD0gjjR1q4qJQObcUV77fHX+k0AM47jcJpMH2ix2Nlpfs99fx0/xmJgWo0hJus2y
	 lhoMM5JzH98LATEruLKFBW0nhzWp2MFflVY9HcIbAzKURgt+VQp4xErDTC8e+C8gah
	 45MyVUIj5wn6LR78qL/09gcKc5WVmTWXIa6iL2d9sd2bD+qhIodsXNPVDOHQqXX1Fq
	 bFH/dw3dDSNkfJ/Hvx5AzihjB0/HmLoh/hqvBhroh0ss6mErhNU9yMHz88xGeeKGdo
	 YxC9lAXHETYyVx5dqs4LjWc/TUMceCFfi23ROnJwCvS7oZPadhJjHR3EYgubhuwkkJ
	 D61zW/DSP3qFg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Lian Wang <lianux.mm@gmail.com>
Subject: [RFC PATCH v2 3/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
Date: Sat, 28 Nov 2026 14:29:57 -0800
Message-ID: <20261128222959.585723-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128222959.585723-1-sj@kernel.org>
References: <20261128222959.585723-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 81D37C000E
X-Stat-Signature: mftkr53dxxcydygmsihij7a86dudjbze
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795905008-918117
X-HE-Meta: U2FsdGVkX1/utdHwATfsXAbMDprHYvFZicOdigj2lVsItsaIsHbT4eBLMrVQZdphh9mhEq9/P6qepN3g4Dvz5eLvMcnNs6eSsW/y6EX9Ml6rEk5Z1qJlORlSxS4bQYh82z2on7duXbEpd94KYD8eMf+kDwAjPHp2lmfeYaZK8JwwISkk1/nqi0eVTf8KUFDYAsdNqfTzbG8sSiqYtJJHToQUncFoze0+mJhGIgdbUrWkRlJw7KK0NiiRhhrKiqCCp6viPEvvXRqC3O8qXBK65gW26cHHr0QXjhaGxx4XIk2acYy+WMEqrsGAeHTclZVVt6a5z4irnNyGu7Wpjzesdo3/+HS0eCg/TNC84MWgqahPeFxGUfhZVEktLiX/OtiE16VmYI+gDL1AHlV7NNjQk4PVJdkrSdvqDIjqeUmulCRnA+CC8+1SFJmcLnexsSCbU4dVFpM+XrnsBqoGdWqJ7Gsspi+INX1cMkAql5y62yjGnzPktnN3Un8y94W9MCblvH6lS/SNwzvMyxR8mpWOIoNYkntf38nRYloz34yNx/im9OXKUKG0CgQpxAPChtLUifiHEax9moDse+Ei7nuSHlexxFl7Eiuhe3zFB71nFaCSVKpoWdtxFlWjdNIangJB+dWJq5ELHDDGs+KgxvAfTw4Lh84F8/JL98su89IMkgxpDtm8yAykJ0G01YGe3XMV6JFYrDmA5DIlP8l79VMzi+fXg8/uj47KL/JA8h8Su98GWghS3YUJyXDVJJOUqjIBF3oP3yemN6nG0Kq323RE8syF5InmuU1HW3XAOgkFrD6FjCXgin6FS9NcaBAMmGtj8wD6f4pGnxmN0ykD8mXJnnOuwf8gRZbxBxOADoiMEnBgUPTrw0irOhPQ2ykNxf4kVVwXAyLiZUHbQHJ/mwjfaIbdramGP3RkZHMEUQ6RIETuthywVMPEwey33rAHNrxDDrNFigAUC8w+jyLGPTJ
 jpmPIpXn
 IKtPGXpwl5ii4YAYDSibWuAYmuuckIl6ZCtnwNbdPKD9NFJPIuTgMZ/hWwP2PlC9RqfS9gI0pzQnmSG7bH0+F/Plkqmieq2SiHoIF54APdbYuYAiXbGk713sy/hlcMWWFPkD3H1PRAGwMzbw5tcMpV1q0nzLobFbt9Y9Mb/aZPuxtic365b8/zd0RAOTiGqFT0jxxVL8b7Gk7AFmvtmj0avOSqw/utjmOjQeXUy4OW62EyYTSTfYLK4qNri3MwWmCZNy4RiHJiBjh2XO2oITAAhEUB6b9Earj9WEtfmnDEp6T7viE23W7K4daodSc0gMacrEYw8FccF7GSo/irPULFWtB8hg1TgFy40AYq6/Ag+SbAZ4ntJbnTR/hW/g3frUkYVoj9p6El8koVnPHBLdvMhXCQK4QB35mU5CcYFPiopbzv5d7SilDybmX5/DDIo7mbuYmUdnlDIF98B+UGvXCd4MfIYQI97M9vqB04nD6/YJCXhjs5VVk4H8KFZedRvyv3Qx46xlkKueTH59rO23vJeFoGp8i9kQUwd12GvoVBiSo6GTlL/NFTcJgWebCO7QXGS3LnTy0umaMrguuDuwgybhy7R8M2vzolYKJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update kdamond state file read handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index e0ddf4ed5dbb..5a91a1c3e438 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2309,6 +2309,8 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 			struct damon_sysfs_kdamond, kobj);
 	struct damon_ctx *ctx;
 	bool running = false;
+	enum damon_sysfs_cmd cmd;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
@@ -2319,9 +2321,15 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 
 	mutex_unlock(&damon_sysfs_lock);
 
-	return sysfs_emit(buf, "%s\n", running ?
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_ON] :
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_OFF]);
+	cmd = running ? DAMON_SYSFS_CMD_ON : DAMON_SYSFS_CMD_OFF;
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (cmd_name->cmd == cmd)
+			return sysfs_emit(buf, "%s\n", cmd_name->name);
+	}
+	return -EINVAL;
 }
 
 static int damon_sysfs_set_attrs(struct damon_ctx *ctx,
-- 
2.47.3

