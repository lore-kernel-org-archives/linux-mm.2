Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA823606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=lzde/aec
Received: by kanga.kvack.org (Postfix)
	id BB7B76B05C8; Sun, 29 Nov 2026 13:29:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8EB16B05C9; Sun, 29 Nov 2026 13:29:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA5506B05CA; Sun, 29 Nov 2026 13:29:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 86C0A6B05C8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:29:38 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1424B1608A4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:29:38 +0000 (UTC)
X-FDA: 85488994836.08.7792E0C
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	by imf28.hostedemail.com (Postfix) with ESMTP id A37B4C000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:29:35 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="lzde/aec";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf28.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976976;
	b=031qgeCRJCvai5GAiaubVrwoWb3Ue/mn0UeTDJmeooC9LbuFWeJzK717Yzdb4XGBZ7R72W
	qK5SljjnxLk8lx/7tSRNyW+kjUCfGlHLyp4SARPKVwwRIM1d/6JAgqYeJkq9fEl5CSphwm
	EXV2tkV02+Aw4xLF5LkJidtQqt+Ea8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976976;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BqBXCS+4/Sub+/LLactHaOuj97TQJ/V2INE3dwASimg=;
	b=BASaeAYw36Lg+F09g3ZZKQfh4/TB3sTVC4FlNLdxA1vWc/OT2r+9f0ol3j9hTWUxD8x3rP
	YC9YINOL37ec80QrWq5xEtCXSHwCYpuQfwZwYNwUANxyI/gOWyPdPThkaZyYRo8QF6lbly
	Mw3HrDdVx4pwNYZAdhxR11qCi4iKwJU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b="lzde/aec";
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf28.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.12.53.23 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976975; x=1827512975;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BqBXCS+4/Sub+/LLactHaOuj97TQJ/V2INE3dwASimg=;
  b=lzde/aecWYrPeC59vPWLS+CnvAwIN+riQOMc3TVPJ4/pHjcgaEnHS2tm
   45oJ7RHG56qeAGlVyeYO6zNOWm6BKV9dbYYVE2QisXNyNQDb4HyGjNP7/
   epspRAcTES1WTWDol4u2T9i8xeFDiC9N9M+ReDuHwfxe+nlsdp+M22WZc
   +uaHb6C4V6GscpzHfq8LYbw9VXY+zUSA9Sgvg2Ry9eTdTV2tlN9z2i3/C
   25qmZgZaX9PA7rdhp3V9KslrcLGwz0HDE0T3mzmqF1ke5MSZuYUM9IWRs
   XMuh1pZ3aUtGxneANsv+It6LC51IKELln/yZ2dK3d+rlUf2vel8nGZVtw
   A==;
X-CSE-ConnectionGUID: ltDQBTTzQyqpi5WG4+hDyg==
X-CSE-MsgGUID: o7aVFZ35QwOcTcMG9sPMMw==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35242802"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:29:34 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:4045]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.30.201:2525] with esmtp (Farcaster)
 id c0cd401e-9a97-4154-b627-f067708d88ae; Sun, 29 Nov 2026 18:29:34 +0000 (UTC)
X-Farcaster-Flow-ID: c0cd401e-9a97-4154-b627-f067708d88ae
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:29:33 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:29:30 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v2 13/23] nitro_enclaves: Do not report a torn down CPU pool as set
Date: Sun, 29 Nov 2026 18:21:42 +0000
Message-ID: <73de223a4835808b81d9f05519f38bd87fcc428a.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: bhzyctu8kens5usdphcmn5m1ndix7iiq
X-Rspamd-Queue-Id: A37B4C000C
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976975-27496
X-HE-Meta: U2FsdGVkX19or6C/+UkAgdVwbygXRfNOutcNYbc9BPN6AxV5y71JeuxfjJnup6WDh4mZxGrgwKexNBGTZNjs/D60kjn0LFbwSsq6D8IMcw64LHP4kaajBWM5lIJZZQc9o3zFwWpz5gOFKF6XwDH52bjgqZAnq9WRK4MIh5C7jLlNADyuviF93bhGzDcbBudDy5b3L7iB0I+ADdoVxZGEIXI6EXr79ApWIlFSsbBCwTv1jdrqu6gAvkywk9MNLzjC1WTtb/aHLxv1X629HLgvcSUblgBNmxDTKw/dQIV9AdFWro1IsheztNuc5JG9JH3I5JhL7Rlau8i0gnYz/N+tXOkQxVsExWxHLhKpZQR1DuVHfVGtptG7ZhdzrOWukP7FW3xsomgUqZrkd1nIgYhHvAcRmkGrh9epJdR/AyzLvlr6laK78BlGkZ4LhG1PNHi9v/onAhC6cSfgK+8Sq6VsDFC8/sLykyaPAa5+6RBRyQpGS9a/F/23NexVS9h042TUNHAxnjEWLDpYxEHchog0xc0gHx60HuIMzgvQy6op24J6C8dRF1WMSbNuLiMg8KJrH6LdIRWGaG0kQucWgPr3u3AOyZi+XAnYLKoDDkZAD3W/aQubuJtALnpFxk9ss2M+AAnp+jGe+3b0s+DjBJkw5OA2ZrPUALRQ4pku6KoiJFDNAj4i2fYdczXPgIAZSrLxGKKu/Ww81HvTSh6NwsAtBB9cLK7qNEIvemx5uTuU/j9Ki6Qh4OjaVAx52jYHFofwO7oSd8G/UYRomLkR+jYiRo5G8EsaD4Yc3trlhiwL+z578QtAKO9otFMGEMRznHKHwUuBqEoQYMF+mJSbzpyBQIJjf2lxx5Yj5KxQbboBRi83/+dvyW/vmvNL3fCFWJF+uF9dIt8MOvEBSbJP9Pqf9/WwP+t65GJovrR+0WufXeOnRXLGQaaC6HT+hL8fK6zgQ6vGlVRsb00S85pe/4E
 8pK2NdEb
 oo74JoaijuRLBniw60hOBf0KcN7ybc1U9Ey+Sam2QClB45aHLQgEt0bwFEK7lmheEo9UmRYmz+N4a18E2Alz9fYxz8cWlPu8p5iQOE2DZpEZJ23n86T3ztYn8NPDPKPH6EWaXDUOO9v77t39tkQpC0gGwhxd6cevfcyLM50CKfLIAJ65aP04juqw4X0nDY1ZDmti2gDGogJhP098mIKoVEFfvvIQ+G/q6e9+97kjfMX7ehiktDCxYub3p23F14jKtVZHcWHekttOFYANbnHCDjC2aMnY+y7qJVhpXLOF8gWjHmYRxSXQ9GMvMXfyVamW5Ot5n+c2nVUN4chZsJwDdbWN64Kq8hC+HHfV+h6mXGjNee5fdZUCgOoxEIYWnPqQtJBN9JfReMf3whNiZhcqzBW++KpAvx6zI6FFms7kjSl1GB/bqgq47qllSzqHf+DQzIe7ExcuxlbibkmabxAGOEdNyIxceBosAIlOvnXo8DxYPgU5QK968ZBAjPJVCfIezd7/dK1dRRn1zOTu6TPRRk0Fs5rLQlLBlA27qI9HkFkNIUvfXXD6urqQ8WDN+haDrM/3+JaOT0OBFt1R0xGMUBfJ1pOJJq52rpTyyjTiVlo4L/+0vvzcSsz35KZB/zUrmXcXI9kMo5GpzqoBQnXEEtnlQ0bDyCsWld51pRvGKPoQZ51xVi2reksCxC8FN3HYeu9EKg6lMSbQ0uH/gr5O1wA9ck3fUIyi1P+To1wBl/v1V7YssgVnWn+iz0g5tIej0F5yinh9osOgRL5wjn7aNRlRQXasl5qdIf+fgmmQqY4tjNVekFEzr72jMyFjQpJYFUo/AVhgFyWEnnplVj00kvDPMkS4gawwPe85f8oqv1W21mjVuFtFZXwUTGlZblCwpdP6zadQJlO+soJe+xm2S1ce/BDDIWM2qtt8HhCo30gSLdL8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An admin who writes a CPU list to ne_cpus can be told that the write
succeeded while the driver is left with no CPU pool: remove_cpu()
returns 1 for a CPU that went offline after the list was checked, and
ne_set_kernel_param() only tests for a negative value. Return -EINVAL,
as for a list that names an offline CPU.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 38fbc09cf6076..6db8cf5c80257 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -388,6 +388,9 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 			pr_err("%s: CPU %d is not offlined [rc=%d]\n",
 			       ne_misc_dev.name, cpu, rc);
 
+			if (rc > 0)
+				rc = -EINVAL;
+
 			goto online_cpus;
 		}
 	}
-- 
2.47.1


