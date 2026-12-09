Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BCCA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TCYeRCFO
Received: by kanga.kvack.org (Postfix)
	id 6B2186B05D0; Wed,  9 Dec 2026 04:27:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63C536B05D1; Wed,  9 Dec 2026 04:27:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52BF66B05D2; Wed,  9 Dec 2026 04:27:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EECC16B05D0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:27:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8634A80355
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:27:01 +0000 (UTC)
X-FDA: 85523915442.20.1E35332
Received: from mta1.migadu.com (out-24.mta1.migadu.com [95.215.58.24])
	by imf03.hostedemail.com (Postfix) with ESMTP id 962962000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TCYeRCFO;
	spf=pass (imf03.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.24 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808419;
	b=0HjGXj1Fh2kGNgFx1KLqOwQaaz8H/FfaJMU669nfJwv+1NC8Ser2gKscRqRntx4kZvaN/F
	OITHgIHIV4tKZt+UJXBgiRs/Cz8Jrw+z9NiSDoAINZ7Pjp0Sn229Rl0680PdMuE7u3tPuy
	Yasv1wgUpDsVyXW6G99aMb+tPnlIcBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zrpo2EGaSv36BfqehAarRD5/aHW2rjNq1ie4Ri1vLEc=;
	b=HROi9OQS/8qZb/EX6fReQm3mTIDmaFXQyOZGvX4gDtnw86w+bHVSim9BZvCZapTfFHDfrt
	DObhPDp1uklHJG6tNHUns7oUgph57+EPbUPIEvypFbRdYaML89SpSU/VI3IXPPWsuH04S7
	WvCB0z21NXO16VlblDzRX99PvVwcI3k=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=TCYeRCFO;
	spf=pass (imf03.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.24 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=0y579xgGz7+ALEaSStEWCaJhbZUyl313k8VXms61E9A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808418; v=1; x=1797413218;
 b=TCYeRCFOnxtL8gAt4kDNh1VYeZ8pB5aMOFV/47bgWFDJv77iqxGQjwu84OWn7M2Cdj41Pz+y
 f2NOOqds+GD16NkrYgkBQKmcl6MJHr0CYrBv2DWcoYsgqkskCSFKsNwAnbiljd9c+Qc1MNinDs0
 2marYQ7/QaLbsD0Q0P3kljcM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1824e61bc345a3cb;
	Wed, 09 Dec 2026 09:26:58 +0000
X-Mizu-Trace-ID: 1824e61bc345a3cb
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:46 +0800
Subject: [PATCH v2 6/8] mm/vmalloc: report node count when falling back to
 a single node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-6-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 962962000E
X-Stat-Signature: 5fak4f1pthakyxgzaz1hrsje3kcbwq4z
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808419-832467
X-HE-Meta: U2FsdGVkX186PDIogzfyJwiHnEkI/FLTa2ZgP4lFanGJHgdml7bVQR5GZbvLGlot0wuXv5GAyRR5gd9z8cXgEqf4JL6gVmBVJiv0Lj3Fx80Q3iM+yO0AKsDuIwSxQAhkSn+EsEPR+1I1x+w1B9Srg89z0GUUsBukrE36OjA2xSZMTUu9BUXGROq6TeoRg68WubgQO9q2TAK43xUB/E8KXe/BHNbq+5p1AguqVPbuQX91EJSzUrPwpN5YFG/3autGSc08w2DksAtLhI7sBUhVOnqwpR2khZmhKzMTfmIWQs3eETArYs61CeqIm2QpZ/ccqSCqPJdsNQeAHanY9trx91oi1r2U3HeBqxKvX8tsXwDIh1zB8LKQRLOzuJ92VyzRWjOyQ7ij2hO02z6j5ugHFZ55eukGFo8oYwwaIcqkvP+RfAMd5I8bVtNmepW3+9gdd8td14Sfq/KJmF6WRWuu8BRtIg1yti0nuDtOBlzAV/210jZ2ShYb4wCHsNttqdRVtDZcIgM1Qf3MbKKQTlQY/JZF05rRekcYHKxBYmfz0v6Ns8S/6ZJ1stx8lqlnO+RBVrmw1k82i/8Sl2sRhxkUirAJ9ueUBILWZ/i2ySnBAwrVwWaPW31itnHsI89Mga6KJJvAgPPqDK4vnDEbcrs0h5NxM4rYtDtyCty2AM8taTCJuIJXKUg+pOJ7oWMPXOWWVfJNdUb+sHYuvaeYrAHu64Z9O9zL/LsT2EAkcJZ1AjZNPaNCRn8BHA19DVumjzETbyoqADcIHbpo6zAY0DDUh90q8jixBQD/HPOwi98GVKGqdpa+b4F6vscu5QM/yR+fy9D3klU2hzVla6F4QXFLP66K3lpiK6UZcO7wg6iPUtd6Or+iyXd3vLWCsfy2gL0GhbbwRBTUD6DRM33aJFCbESnGsTSMn0UFsl+lgTFRa+pOZieWyhj9Wgxg/p0gxMPbFSLQTB1tAyvTSAZqTT+
 LPeS++82
 MZeJRiPoBIrYK55zEVxWWfmRe8jynEm9NtVG3O6TF5a8WPguU+pyYV+IskJ4JJBStVta5Sa3cZaRn21HInpZwou2og2AavG5hoZorx7zH14RMyLkxxXRgkB9UXPu0ti4iICVYH+NanwBFKW7/NQTIg/RjZEOPCG0d2ITYY9Ea3pMmQ7yp9WnTMXlFE8EuJf/z7L/7/LdXLZ2HqSs3GdlBZ164NeECf2OapGGPuuLz62j9s5krvV4p25/deujwrjIe2wrYZb4NvL6xf3Qae3jslneyPEiZt1PaNF+SiNCDQkmEXpTDHHLCFZ2lexqMamQ4eqNDaSxb4kkSUgEZjSzaF+RhIRP5VbVnVvr3ozh6SfSk1BnpKYcrMCg64gWNlFoP4ye43IZM06m4OSdogAmssap9W/7MnCXJy8xhROnuPAthzqPi5Xxmgb8Y3KEnxA0eYvpP4xwMZkCpWczKoWmtvSdjvyp/7Mx8wTKuUJuVpoIKJ9z5VeEnBX7gCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

When the multi-node array allocation fails, vmap_init_nodes() falls back
to a single vmap node.  Report the requested node count and the fallback,
and downgrade the message from error to warning since the kernel
continues to function normally.

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 5c2efe4b7a15..3d20f7907650 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5703,7 +5703,7 @@ static void vmap_init_nodes(void)
 			nr_vmap_nodes = n;
 			vmap_nodes = vn;
 		} else {
-			pr_err("Failed to allocate an array. Disable a node layer\n");
+			pr_warn("Failed to allocate %d vmap nodes, falling back to one node\n", n);
 		}
 	}
 #endif

-- 
2.25.1


