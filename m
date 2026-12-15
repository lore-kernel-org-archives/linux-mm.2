Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD8D0606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TUHFeRNE
Received: by kanga.kvack.org (Postfix)
	id 9A9A96B05BD; Tue, 15 Dec 2026 06:30:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9335D6B05BE; Tue, 15 Dec 2026 06:30:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FAA66B05BF; Tue, 15 Dec 2026 06:30:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 563A76B05BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:30:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id CD49314067F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:30:43 +0000 (UTC)
X-FDA: 85545999966.22.4027425
Received: from forward101a.mail.yandex.net (forward101a.mail.yandex.net [51.250.124.97])
	by imf26.hostedemail.com (Postfix) with ESMTP id B950E140011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:30:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=TUHFeRNE;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf26.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.124.97 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797334242;
	b=rTJgJam8iYe1mYTZ4Nwi+Eh3vojSgq41Ub9sskC2CbSgI18CyoJVUJJstcuNfSTfOSdMxp
	zkNiOOaI3RDq4cAO5N731sqCXg9x5y2Khil0Lh0rUFgBDLyTOQSSlLRg/L87UKoq726Xfu
	y4uhEt/qLYgQpoqyGjc4JNIGN0yk59s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797334242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=BHYzxfSw5jrP/E5JZmGgGlopzi7RC7xcI1C0EKR4ADw=;
	b=U6m8kWO1fQpLXGDdZ1RVahPzUh09GBLtrPLCg/va1NMsFoyQMyFOssh02v0ppFf4l2PI3j
	96Vuiw9zGWi+asZ8+RhQHl6cFf8OGagpu7zcKj1uZMjcMQlcSSwOxlGl5n8ZkSMyUQXOZ/
	mlNzOaj61A9dqtvjwhCfobSsiIo7Y2M=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=yandex.ru header.s=mail header.b=TUHFeRNE;
	dmarc=pass (policy=none) header.from=yandex.ru;
	spf=pass (imf26.hostedemail.com: domain of dmantipov@yandex.ru designates 51.250.124.97 as permitted sender) smtp.mailfrom=dmantipov@yandex.ru
Received: from mail-nwsmtp-smtp-production-main-59 (mail-nwsmtp-smtp-production-main-59.yp-c.yandex.net)
	by forward101a.mail.yandex.net (postfix) with ESMTPS id 3FE7180BA2;
	Tue, 15 Dec 2026 14:30:39 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-59 with ESMTPSA id TUW37QFZiqM0-tJrW9ZQ4;
	Tue, 15 Dec 2026 14:30:38 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797334238; bh=BHYzxfSw5jrP/E5JZmGgGlopzi7RC7xcI1C0EKR4ADw=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=TUHFeRNEVCpJosg76sX3+76+f25OnJ3YO8GsyXdrUQjOQMu3mBWWvB8SEnr1gY9w2
	 SszPWm6UmOatLQLQCP0u1Tw2uotgbVS0FLE99ebBeEMQLUxz/L0o/yC0AA2UB3jWJ6
	 gxUElcJkJ8BwhnylKxis/nj6evDrqybDew3ISICI=
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: linux-mm@kvack.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] mm: kmemleak: pluralize warning message in dedup_flush()
Date: Tue, 15 Dec 2026 14:29:54 +0300
Message-ID: <20261215112954.117200-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ksbdb1otygthus6wqk791q49ra146baf
X-Rspamd-Queue-Id: B950E140011
X-HE-Tag: 1797334241-360810
X-HE-Meta: U2FsdGVkX19G9CT7DcU6m7Z0FMtKtB+PmYUD/ksnFe2LitjPQwtYa723wnGAMPTW+WDa3e9wJgY0s2tvLNx21DolqvKswsb2vg0vw82mJC1mEJHF2Sv4Wq4/jTsXBY3vo+PhRQqIonPxCdmui6TfwoHmRYmCI50NsX+ZpRE4kukiHj4SF7XoAUrNlj1KBTTvQQK8IFZW16EQf62Dv+VIzGyQbyNcLPxzBA+iXeuMyr8RK5Es/QsqBK0Jfn9PgSjWc3DQgUo/C881PZjcPXpFGaaCzLUTuBY/SAyntFlhD9eDTDcYC8bKeFH3dQ2GA5vp4uSwXi1F1Qyj1KvjEtvEqNCTQfdLtMeaZKS/bwvcd/Gvjgu3768KYTBPlNUJGHqf937T8wXLgt3EUJR+OYvrv0EHDV33ZuA/SGTP6eFaGeaqMJkeB9NdIm4ZRzJiPyjPYQGHDd+ha2r2XNuDt1cdQOmw20fvg/V1GNyL4GMFNUx+9rPteXxUY3Cyy1/r1YxTzlEIZm0n9m72QbneSZiE75NuJI6lwCnfVCutkTlFp7ED9sZxidaAIaqjB1zTLy1Y6z2ZnB8UaN8IhXO+IjAdpcMRSpVgR2kXBy2lsJbnqpcGwsvGJzs7oLQ5bTCmKak/pYP9jxtHF0szGjtcvjz15xhzcT3O+Gd45lKFU40RI7vcRwo97zOjIfH2IbIov4YmEZrxJrr4nDzbLTn/n7KDZsVLGJTki5bRXYJu2nQnCAd902NlZxkINr3i1MahZA6foUJNL29afEVoayS5PDH8gM87BWBYx/OqVy86osFNGcuWergn5zJ4aisUx5a/SMLUVrWplecXT00Nv9QPGh4cYy0gcYJA+BanvC9aHqYkpOeEqVdnW88R/Nqy9I4+x6YQp0evjV9POvoVjbRsRE+cE4aZfrtkc7Pnvr5bld39WEcEcjK8TT2gBGNq5nep/AQht/uEn7MHJoJk6e9RItt
 nRs2GILw
 eA5cy2IcNokE8ir2GXSJbNp+KIOOkF5DPNUUCFVrcCmf+V4WD+p+altdBU+aZoC2kKR6sV2y+9Xu2IjJhIqAzT0N7989tTUWCYRtq63YWwMnpY/2UZTu4iFBHQzIZF1gXlQMf+eEIwNDbJ9JAV6hNyFP5qLd8E1pZ5rL8+zF8XCkm6bHLja00v+h3IbSGHh1fEbfKWNtC0LctDjtDPkV/xIoiuvidzGSYraCjoyU24KoeInIML6gLKw9TNjpXGdpZhjQRgFAoYWr4tY+bzitx0kkOO1fYSvY3n54zwtQyud2WCMSNlnNLAG5c8LG9s88MnjWDS9snGEpNpVhFbYVQ0kAU/Cd0ESzs4XRHKxoclvbHUrcY9Kf++Nyj18dc6Sj2RwzCvTVUkc8iPWhMu+bCnhDxZ4+uItekQvfRnADZNpNXvt5Q0c3vOWzPo/YX9TYHbgegfOck4HxeQtS+QIZb6c6jSMw/Il3EXnzeljizR4zA8khSyzVOWeVogW2fH1W9ZEu4rQ6CWsQP1YajAho1yr5YYdJQwwyQUd51iYIypmiOVU+L30aE0N0EfXewIQq3kcemZKSACYFF/WBv8dc2PZf32w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the convenient str_plural() to pluralize warning message in
dedup_flush().

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 mm/kmemleak.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..5d98c70a3226 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -89,6 +89,7 @@
 #include <linux/err.h>
 #include <linux/uaccess.h>
 #include <linux/string.h>
+#include <linux/string_choices.h>
 #include <linux/nodemask.h>
 #include <linux/mm.h>
 #include <linux/workqueue.h>
@@ -1848,8 +1849,8 @@ static void dedup_flush(struct xarray *dedup)
 
 		print_leak_locked(object, !coalesced);
 		if (coalesced)
-			pr_warn("  ... and %u more object(s) with the same backtrace\n",
-				dup - 1);
+			pr_warn("  ... and %u more object%s with the same backtrace\n",
+				dup - 1, str_plural(dup - 1));
 		put_object(object);
 		xa_erase(dedup, idx);
 	}
-- 
2.56.1


