Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DDD2606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bAyfjyGz
Received: by kanga.kvack.org (Postfix)
	id 1BC786B05BA; Mon, 21 Dec 2026 21:51:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1944D6B05BB; Mon, 21 Dec 2026 21:51:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AAD16B05BC; Mon, 21 Dec 2026 21:51:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CAA416B05BA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:21 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3E6B41215F7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:21 +0000 (UTC)
X-FDA: 85570092762.16.910EB5E
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6BA66A0003
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:19 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bAyfjyGz;
	spf=pass (imf15.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907879;
	b=m8enoW7SogR8/DjxGOQctq7C+lFKVBjTZpb0wWbPIlQGJJvVn4bn4JLstfckJKIpdqrLqN
	5GfWkrb3BBj5bRJUXPjzAvpxC9cl4st53koilzOSs1Mz55vml/l62jfdwLn/4XyimRrUct
	xAlJOx4ejPDqnsQlUblKp4D+V4DtmZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
	b=osSE/c7QM3cBtWBjwDoiDDBDzzqF+3ioQ6XlrrVdbOJFVHo9fTfePpyKKz85BlHzy6dJHp
	jYt1e1ZixX6WSk0QvxN2aCXmaugWEQVClLKbuoQOKWH2eP275UAsxnc1QdhinM3sHlrozT
	nnREAlTc7xbCzmrsTZo8RV8dwqXTrRk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bAyfjyGz;
	spf=pass (imf15.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so127650a91.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907878; x=1798512678; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
        b=bAyfjyGzqsECAt+3sn1gswCWosgPhhfKriEKIR0K7BsRpm4b966W+kmQCJnAv2YoIW
         QVS77HZ8/Z8PbDv+hQIFlf4jkwK+qaaEiT5n8a5FZABBXBFb2LThAk0umbJ1f5Txgyde
         E8V9PH0a2tkPQ9oqsOKrp84PJAQ039cPTvhoo85XGTx5lZS+YoKXweQMir5upHy9ozXa
         CZJo8NlEPTryrigpR6VvIM1SKFaB4chbomGqPhjvbIclZ97L6DeEr75cEhibCxJz2r5j
         bosky0o9LY9httOHcs7rbrdjqEdRrkA6tO6y+BjhOz5bwWGzMR9mZhjrXa7guWjLVtF8
         XJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907878; x=1798512678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
        b=ChqiidP52Dh9q+lFfA4/WfAMYnjQn7G6968M5kpclPvKm58Cj7WPB083HTlurVoEm8
         eAFQ+DVg63qVP9iTQTkTTwLqOGA6aoMilYiaIzyCuCtxgQg95+wJwFpOY6HT0tM7hDNt
         /6WbqzwdvvcxyImst5xRDxV7kbhOadwlxULlDB5F3A/DiZD8Rp1s0IlUAzFXe5NRX88L
         DNk5+d2EB1KZtGLb2Gy8HnwKh/6nCpEfOtA5KcodZDay7RUt4aw1l8pTyes0sH298fhe
         zJxi5OKeHJFUbt+7t2WfK3T28CfnEZ4G+Vy/K38A8dVnWLni2HwMcUx3Gb6ECzKU46Q9
         gMQA==
X-Gm-Message-State: AB4q+uHkByRgkzq6BwCRf1CwPGyZU9X7IfhnDEU2d9g3Q3GuasFwy0vO
	4Zgu/GTA415ifwkP7ctjEu7yT8TcX2MCPcVfR+A3TKh/yEsGBI206DlHh09m6rpcL+4=
X-Gm-Gg: AZFdTZcedItynxNq+KZwXoa1yefN4ibiTQqZmRvpQoF4BujgoUJWQTSk59rw8l9Gq7t
	czzcrCyd//S8ueE9Hq6HR7UVKwOISium/rTK7bZJy6EDzLBwnx0lZravS+lKCvz+81XLl9Np29B
	a1TKjfQLTmYjNXgrBMu65+4BjmvSnEDBL2NM6RpuL1VAVzvuj1W8gXctoN5X6XPlXuf/ouwhpc2
	AccT2+MJSNbW4Z1n+g8djPxIK92M31hahGYTECmIU00YycPvmLV133SMKEj5eQvgNrA4IauHwwU
	WQRsjQuYDn0ao//MNwPp9Zj3GQa/TNfL7Sw8Y+wba+6EtifHlEepe8HjalWumW41rfgajpvh5BX
	K1+33AYQRb2btUKVG1wN1QRdpKVHDZjv/lzQ+xSJzW6yhrxBTJbVSM14wg8vfpEI3v8OiMVcmyc
	DBM5SfQ6dusioN5T8qbJnF+9gt2YBOSO4qapnM/y2X/EwIWMZYki5uhn0xXuFv63oF88VBsUIfA
	2TV4pOn8xEaMvSkBYYRlVXZfrh1BSbcwXlwnlaicIhv0t19TvNlAxSnR/4WuBvE3wYIQLz2+BRo
	6XEo16MyFO1UEzF1Mo+GIpIiS50xFBJ5S6cet8c1UuwGpDdNtiDeCI0AO/wAF/YANootXdZEX9Z
	dQ9pklLs=
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr619375a91.46.1797907878165;
        Mon, 21 Dec 2026 18:51:18 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:17 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 02/15] mm/swap: clean up hibernation error handling
Date: Tue, 22 Dec 2026 10:50:42 +0800
Message-ID: <20261222102026.16f384397572-3-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6BA66A0003
X-Rspam-User:
X-Stat-Signature: gnjzty6w6k5u6isrun6t6hso1p7gxwba
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797907879-231630
X-HE-Meta: U2FsdGVkX1+dh7FMT2mSNDyBkU2KNPIcy14nNCg14+NLPqM1qJCe6gdgo9FxJ00VhzWCUZyG9+X30BtTJnNnRblPkgNt7NWR5qHMy4lhP4xoW7FiGXfRmXkRXsjh6RUxsutCqLI2v2uqEKF0hZP0z1aOEFd4jQC89+8YELekXngyE8X/1htZskchZQRs+DHUgycwnmxZylEqa5Vlp4wqKAo5PB5m+Y+yOHpB68BbyR11kWy6O+sItFAO5CNpnRCvtYmsGq1vYapzPYB3SKXuZs77AYitQgCOTD5Xxl0Kn+PEtD9WVa5ei2l0K0nAaxonv6uKDktJ0/UOD3HXnh9MMA00FjbDQe5/YXzUtNN5LunJFy97zkKtfesPlsR3OjhPzGBwhmsSCaddFcZayJ+cXePAPq1wskUsCg7k452OtblCc0DGuEM2DqyczV/DfeVm/keXOJYtaJwFm4PoySFHgu6homtNth0Db2jNVqKHBxWB8fZh4Xjj/k2/g8GNesUfspV0h1CYeN1dnRgi4qlhQrikVd/XMhGJJTz3YPHjCMP2J5xg+aOI4XkH/QE37qeiCH9ABQ5FXfe28avXxTl6lbV5l473hJ6bkwpAw96o8Y69DF7MicYjaj7J4cG1/uP8ZlrgzbguT3Yj0QgnnBQszzLN/umlaVOAG8/w3b5cybwPfnhHgb+AHfE2N3uzF1UrE1cfNDL1v59sGtcosI8BHpbouo6JNTd2iqS2G3Lh8VL0IKFmeQgHHcW5FCMVR4iFLpWoB3mb5b1kxzR5pgqywt/xhJl4Cv9dV2eHlN/kM4+LNmFnJw6jjoWAtQ7lxvktZJ95MZ9kOwiisWqTeLybgChzT6QSIcZ/EdKDxpitCTWO98xdVVu2obXmIEU9EPmWdNnVQENcAvCPr6EtquAV9fbmk2g4iqGvsKgNOMUpo9FlyhljvdvC9jIw+kozRErWB+U1z1sY8ATH3vWML0o
 4j2uK/8v
 wYD6YLGUhdbQYEzPEVHjUBIWVoc/qyARutYBSOC0BnPcTHLJunaUqxJvdbLnJFj2L3AmDI85LmYLL9ra08k8VfEA5E4WWVTH3uDOkPFygY7RLCPx03DihwGS6Ao1sMBU2CrMa58FlBm7h+KS0byYVX5nbt4rdlM4EKfkwS5azDIJnSwMioIcoHXWMj9Mk/rFOlX+oTWSTbsux/QWOmpUQy5ltA9h5F7KGjkt7AfxrIlJj0tFTuWACKkIdpubXIXnvLvBELwDzv2340UO+IYhAP8ZEIQRTifChNVMFl3hbk+G0Q2XnjtNaqD2ZQxcmXLxSm5H2lUXNFeYdc11IdXs5D4/ojSMGyQWo9pL4oI8GzJh1BMyIo+sm9UXTnmlaLpZj2Yw/Km+rd4Np8NrPMdu6wYJuzUIFQ2z8+pgTP+YrNHYSapvqoQp8iOhVVumfdizg7sZuFXu2HXV/IUpPBhpmcQMZQwXDUkb0N8mQZeI3bGQS4JL9AQQIGn8urZdXR+slu05wsJ/Tj8eyNSuXLgDIlsGwfuFoqYviDkknLKxdxM+9ZwvBM30WT51Tydpilt7Pm/LWFS9FCKRtFCVC0Erce4O8cK610M0rL7Mo3NYMyrx1HMfd1R/1KnjFY3b9STZg7ciMT5gwBHSi/Sr50LeIMOXsvPcSa+bsyqoXgK9Ane3Q8/QgbM9dl+Y3XrLAyPfJfrpPGh3WvzRzJ96gWi4Wo6WkEazzSzVyN0lFyBJx7SYfsPiK9LmiVewkVzEHyHEZANSg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Restructure the error paths in pin_hibernation_swap_type() using a
goto unlock pattern to avoid repeated spin_unlock() calls and simplify
the return flow. Also simplify unpin_hibernation_swap_type() by
making the si NULL check inline, and clean up find_first_swap() to
avoid an early return inside the loop.

No functional change.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 39 +++++++++++++++++----------------------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 6139f90d481f..940ec5e4ef9a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2332,21 +2332,18 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
  */
 int pin_hibernation_swap_type(dev_t device, sector_t offset)
 {
-	int type;
+	int ret;
 	struct swap_info_struct *si;
 
 	spin_lock(&swap_lock);
+	ret = __find_hibernation_swap_type(device, offset);
+	if (ret < 0)
+		goto unlock;
 
-	type = __find_hibernation_swap_type(device, offset);
-	if (type < 0) {
-		spin_unlock(&swap_lock);
-		return type;
-	}
-
-	si = swap_type_to_info(type);
+	si = swap_type_to_info(ret);
 	if (WARN_ON_ONCE(!si)) {
-		spin_unlock(&swap_lock);
-		return -ENODEV;
+		ret = -ENODEV;
+		goto unlock;
 	}
 
 	/*
@@ -2355,14 +2352,15 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	 * the same session.
 	 */
 	if (WARN_ON_ONCE(si->flags & SWP_HIBERNATION)) {
-		spin_unlock(&swap_lock);
-		return -EBUSY;
+		ret = -EBUSY;
+		goto unlock;
 	}
 
 	si->flags |= SWP_HIBERNATION;
 
+unlock:
 	spin_unlock(&swap_lock);
-	return type;
+	return ret;
 }
 
 /**
@@ -2442,11 +2440,8 @@ void unpin_hibernation_swap_type(int type)
 
 	spin_lock(&swap_lock);
 	si = swap_type_to_info(type);
-	if (!si) {
-		spin_unlock(&swap_lock);
-		return;
-	}
-	si->flags &= ~SWP_HIBERNATION;
+	if (si)
+		si->flags &= ~SWP_HIBERNATION;
 	spin_unlock(&swap_lock);
 }
 
@@ -2481,7 +2476,7 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 
 int find_first_swap(dev_t *device)
 {
-	int type;
+	int type, ret = -ENODEV;
 
 	spin_lock(&swap_lock);
 	for (type = 0; type < nr_swapfiles; type++) {
@@ -2490,11 +2485,11 @@ int find_first_swap(dev_t *device)
 		if (!(sis->flags & SWP_WRITEOK))
 			continue;
 		*device = sis->bdev->bd_dev;
-		spin_unlock(&swap_lock);
-		return type;
+		ret = type;
+		break;
 	}
 	spin_unlock(&swap_lock);
-	return -ENODEV;
+	return ret;
 }
 
 /*


