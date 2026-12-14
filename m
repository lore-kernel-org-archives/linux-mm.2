Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31136606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGmxmlNF
Received: by kanga.kvack.org (Postfix)
	id 88D646B05B6; Mon, 14 Dec 2026 12:40:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83FA16B05B7; Mon, 14 Dec 2026 12:40:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 755206B05B8; Mon, 14 Dec 2026 12:40:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 483046B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:40:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 84C6F40467
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:40:26 +0000 (UTC)
X-FDA: 85543302852.04.7FFED33
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	by imf20.hostedemail.com (Postfix) with ESMTP id B1FAE1C000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:40:24 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dGmxmlNF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797270024;
	b=KfrQrLey90ZK0JJk3VPxn2YnUV+PznNqz0lVk/UJwum0OOG32pLFfk337wgpsz3EEFwY5M
	KAwMgi1Lw/wNEjbJgQn+aqRKPov8FxpGH7Btufpe4Va3U4qHwk702fhfj4KI0V8cI6HurW
	VrbZkR5ZSRkzsunvcvTNA2pR9DSUw48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797270024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
	b=p3cOflevhvIFeSQ1hrinh1COIGTlBCxRIWMCkB4GRQss31ob+dHXBt0h42JC6TCrB7vH9s
	Tq5HAW4c/t+j1XOv9tV9rPiSg5Q9nQQ5zAsMxmEBUyf7IctpfvESHSe+Q6pHb0pTqXEgHv
	kItbAko7I7Tsn06wNN9qk1cd09AHTRM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dGmxmlNF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.175 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so8242821eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270023; x=1797874823; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
        b=dGmxmlNFIGNvuizezEyJyq6NQsmtrcJtHpfsJ37s+7zS/Hj64vp1ZajX00CskfZCvL
         4jmjn5uL/gCbGBKCzOlr5ytpRBZuuEuLCo+w0rfmVGznHH+xvdQa7cSIWMuCnmlTVEuK
         2c2RIvn72SQ3xo8Bsupo2SAMU1lZUPz+recV6AVA3/blsiZNFUpg7vqwp52pQdekV950
         u013WHSQMrdeX1pXSHpnL8LDDtB2gaDVdPPBQ2ZAusxFelbXnlNTITQ6J6R5GAOxLOCL
         HUqEvV8RdX1MX1p2C5bgEPf50qXzGL4csfGogTkxy6ifK6fL9HD7RzpsCVLv0XkvDi93
         cB8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270023; x=1797874823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
        b=z1VfFnGZ+5tXiBvMJosrK6Xmcf000NGZSXaCVx5wXC89uiqi7i+4Koh/phamiMMVbl
         4ZX+4U7LPZ0sovM1tjGTV70VSbD5MooLSNouKS6apJqGrLKyoNeHEdUSVreu9I6+63JQ
         2n/FHwpVjKUgS9DRyAorI3yenH2yYPOUYuBw78PRCqXw+EPbWUU05/aUidZpF+vkmeO3
         xwVn4lrvGzadfJeLw/80R0j0GPks/wTQznycgnZLqhHDLg0sWzsFxQ+JvLY4aHSqjJTD
         Prqgo4DuuwVgq5ISel1jyOV27cs/f2ifjPbZaNQsBBDUTOtKutYOwJ3UMce3HVbz/f4s
         we1w==
X-Forwarded-Encrypted: i=1; AL+hErG1hIgackCvevzPqdskyZnn63Q2R5b+dpm/O3GJl2JfgHw5WqagflTeIo6M0tD447HD/8C1T3uwyg==@kvack.org
X-Gm-Message-State: AB4q+uEJYkdQiVfc4J3SQFWWJqn66CyKmF/eQSFc+qUvk1eEtaY8RPXZ
	V0wZ6oKAUz4g/N3rUTW6s6XY2NPknzS3sZM+9nHYstL2M31HXFM5VyXy
X-Gm-Gg: AZFdTZfkjXGI7y8AAsRue2VADqbbEwzhPlZZIKCp6fE0jmWgelYzx5k39mzll/Lz/U8
	tel8O+OlCI/NerikwS2zNiK+5ePes+JVjPEDRlLLlCpHT+mOcIuABF5lzFz+t62WpNSZvZhy4c6
	JmXnvX45iXa42TtCfbtmDCeIskl1qfgG67SZeSMgogC+QBQNxTCDBucEp8BLnuDCgH1JLAdXi2J
	ADD7wO1onHb/uITE5rD6QVVGlvei3NuhCSQnGNhRcYImk42mk+nPpmNgwtLRoLAGvoz53amy5/t
	V05t7Qx0ROaEMbZyBuGdeJinXNmcyecgbh/CcyEnzUR0JDxNMvAZDgfv1eNEBHWIFLx5gfd2toP
	vfs9uyfaa+roS+55SPuNVG5oZYtKMUDZ22iRvV0IFbrys+S3DBVTEeZYtl8nuamjG9MmJTtgBrA
	0mdSE7oeHQJvz1CI2XYvHIDSVtTLB3vxGe+/ZEjSnVnieNDWh7dtXWpJQGJvhvREIHS6CUyFl0K
	tVtoDLx6vDahJtPm1dEK8S6lIYN7ZpMZrVG/yy7i/ej6pzkcGIOTxcb+ABxWZ4J/tX5F4pg1kVW
	m0t4FbcH0aizot1n0dW/bsxORcp668Ka22B5vSCg1apbh92dI2E7lMHZn8rgd16Ney5F00ZGVYG
	R6LGxMquXfxkeOtumbf4lrBZpDzW/Hzw+sg==
X-Received: by 2002:a05:7300:4305:b0:389:fbcc:cde1 with SMTP id 5a478bee46e88-389fc99ada9mr7846197eec.39.1797270023363;
        Mon, 14 Dec 2026 09:40:23 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:22 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Date: Tue, 15 Dec 2026 02:39:02 +0900
Message-ID: <20261214174009.95841-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: zkf6tzbhu8x9b7ksqxmdmpkhcfnnna1e
X-Rspamd-Queue-Id: B1FAE1C000F
X-HE-Tag: 1797270024-726817
X-HE-Meta: U2FsdGVkX1+1jd4kOsC4Q07Bnbc3PPL1FuIdKKbenAjQfkjARlGgj7+BAmWjmQs0LVvZ3Pc6hGpiK+AKnO3ef9uWyGjaD0zujlZOup2/8kzrUe9J4UDcbwXKirFicUpHpPOYkn0RIBT9ICVQVJ1unhPJQLiu60XlkTAqYVaoZY/FzNpIMf/OMaMNHFgFFwCrZzQPsXaNGRPjeAIuwGpDfyUjU2TVHMuTmzA+TBcJ9rVQ0Mo43jMebKJKa36vwaTxAWcBpibiwxeN8QMbCGBw17f4NQkIuq4OxnicdOLafDVewlzr5HA3+Ze77cT/aPbJZ8nhyTaO69f9PY12uC+B9QCWO6tjjSTYHyscjzOMoEy8uLqmeTMSzTGPjBlJ5A2M+YjBmkZc/+A4fU28/5cwJr5YfHrwlzQTycKnL4dxyMxv9WL5+wcdokadUEy3NUTW3AnKwXfasOUkQqTReF2hudSsDdlGD0z1Xm2GNrQVgzdGYIW2D2MdTn2PRvGnfhup2hU/dlvIzeOBKd5It/SqKDBgYYCqe8ijSvlKGQ4Kp8qDHJmr+dfzpKgDQJCazkhATke3WqxaDnYAwBTcVJ7Y4YgGcc8lyjXM+Mhr2l27JWX3RlXl6Z6b/o+lyRdscPIPacTvwj6TaTaNmkSYIWP3E6KJ01Ie2u091zEvo3bt6LvdisWtqVLh1ivuHuLAh082Y5g9CfXeoBMss07l5oOFF2NVvcNH/iLVYgUjFsh0ZzUXN11Nyu+EXJjiPHNQ+VxTABcGEWl22hDMSPOcZKdjJ30t/qfyqdADBsuy3Y54FhTDw3toUCBLvUXk5ZPIzb55lD3yeXDJNKHuPL8t6L1TTMkFNRDrdyRRSYbuYvQ1SibyW61IvXuqw5V9grJcPE+lDsDZ8j1VEsTgQGzIfL3ZEH+lksaNuoufhXb94mDA5i/RAmNEdlJT4rueocd186JviTK+8XNpq6zTxVyLbku
 +zKQ37ta
 EE+xdZzwmRXxP+SNKD+DOBWQ3DgbepRlIS53nP2TFA6FoTqZXlqBbY+AVCL0qbF4WZG3Nz5lsCdgZmch5vg7KBKEwwzUA//zCwstjD7TaYH0sOHHHRUbGW+3YJhyu4ys1MwNnCWwF3+m0HmQtW0LhMruppdC1mLBYMCCMFiQm2HpbFVOLeTZc9XeISd7ED+tjDOz8X2BqFe1j3HUp5GfRnuAPsICCIwnf7wUt9WoX6tazNf0h34jcRTfBMYyoiDhQzGutYacMYyOhjRNDapeyiataENaU2oYz2fJtdC/l07ZU9RIkqK3FFtzRdlpF8uz3DRuQePfR1098Bj58ynVQylrNFgLzoLpCpcJuZFPb9hEKWkfhBXKFu/S+LwwmRpSBoqvop+SecUCK+0m5KQwS0ZB5+kaNPqi7ckBTrYJBiSQwH9qVOkzdnp4kgaVOh/HhqSCPh3gCrNTWhnWB1Xvy9ZtIo6NHCNR4dyJuqDG22rhH/fnazpYdqaHJtKlaSbRZdNXAYuncV8lHLkhgNJ8hJ8Mol6dX0LRIElQ1Uvs+elQMLuM1j0YYx0MCwwQSV9cOhxLSF1mE1fWoKKdcDXKQwhwXXpCvHlp95D45ajTmTJqZ21fm/RIZ0Tp2Gez3q28chSPMi5f1VhFea0ZQNDj5c0qdnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

reserve_crashkernel_cma() prints the requested size, but the reserved
area is rounded up to CMA_MIN_ALIGNMENT_BYTES.

For example, crashkernel=128M,cma on arm64 with 64K pages prints
"crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.

So print the size of the reserved area instead of the requested size.

Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 kernel/crash_reserve.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index eee37a11380c..84b8d31cfc55 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long long cma_size)
 			crashk_cma_ranges[crashk_cma_cnt].start +
 			cma_get_size(res) - 1;
 		++crashk_cma_cnt;
-		reserved_size += request_size;
+		reserved_size += cma_get_size(res);
 	}
 
 	if (cma_size > reserved_size)
-- 
2.53.0


