Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1587606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D0al541O
Received: by kanga.kvack.org (Postfix)
	id 9FC736B05C2; Mon, 14 Dec 2026 09:03:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93EF16B05C3; Mon, 14 Dec 2026 09:03:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 826946B05C4; Mon, 14 Dec 2026 09:03:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D787B6B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:03:44 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 33060803E8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:43 +0000 (UTC)
X-FDA: 85542756726.18.D19E6E3
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf17.hostedemail.com (Postfix) with ESMTP id D19014001D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:03:40 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=D0al541O;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf17.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257021;
	b=oVwECSqZS3b24D5B3s8RQA/JRP/imwF13+DXJ5//ysNL6rqc9o0nBpTyPp6slcNT6P11sP
	FHYoOZQ6KnJAzDVX6dEJ7MUa0DqR9FhU/cbilkWgcCxn1YMXr2qc9bQG+LZGLF1eH3STWJ
	horWS+4tN2YbXt+I+R+SpSdx7c0wYGM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257021;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
	b=L03vsQZ4xhUpAherfa5h2A3vdLTmP2eu2kTnp/115CFCetizRptaH9wStzCunJVrtYT6Ro
	MzDzwD5Xpn5hGqnZ8E0jhr7QR3mOfSDpop3BK7i5h2+WaCPajhTLw92+KUFHomRXyfLTcC
	39AYY3EHiIQCjdPWPf45vjiQR2q+NIQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=D0al541O;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf17.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797257020;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
	b=D0al541OinODI64HuIBn28J25nSZ1z9Mp3nVCvg8qugTpN5+OSfkv9BFZ7yC6cQuwu9all
	HonwR5E90wC0ekHGxxfwuB7Kibn47r7ThHN3yzuf1iPlGFGEwBQgWMWTqKJpUUw/zcdt+Q
	KFsXfkpsqDHMBz+DO8hVwjNYSoFuAIM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-247-Aumxzi92OkCnHaxrpZxcYA-1; Mon, 14 Dec 2026 14:03:38 +0000
X-MC-Unique: Aumxzi92OkCnHaxrpZxcYA-1
X-Mimecast-MFC-AGG-ID: Aumxzi92OkCnHaxrpZxcYA_1797257017
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so7518345e9.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:03:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257017; x=1797861817;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bl02VcFNKUqZKbL/a48JufB9BPh7X8MKnoj+8oAOJGY=;
        b=rGKi+UI0q8XVselcP9qsO/joytArtxCD2fgD8Jp+BT8NplNbmOqve6Ncxg0vvP+ySa
         KM2obu12vGg+io/qPCTva2zi63PmGI/vXwwyOD9yD8YQPYYDlqLluBaan/f30Fu7wvhF
         mx2RTckCUCjIRQXBtFRm9kA+S8jIQQPB5e8p1L8YeUaDMOokXAg6RImbXVN9yqpaZg8L
         +4PEUmvW2oqP0e/9sLygXwBZd8KM6mPV0HUrlZ4dshkyocoAYIizcDAxNxhFbWYtOOt+
         BxJTI1+LIBp6z9LrKJ2A8q8rgwfarrIVRoL1yo3Kmgzcra27n1mn3K6T7qykiz/cVxhp
         EiIw==
X-Forwarded-Encrypted: i=1; AL+hErFhRySwKH+FjCqXrm4+FtDwmxj4cchfjfDK7INTHaI/oMYuX0JGok+I4NBf6hnPR6X3zu3fk0nWkw==@kvack.org
X-Gm-Message-State: APuU4Z8Ncxq/S8Z8glBdQgBWJAk7ojHkSFtROho07ATcxPd21TBVEw3x
	5aSwgcwPF2zhwNy9Acl2PVNAb5EWH78qsZsxSt7lYIg93tlkAq+Xl0AnE0FCBBYWXES5vtH8jwh
	EsJUN/FdXpwBUrOCQccK42/awAhP0r1sMcgEEVfpcFPuUPRs5nH70
X-Gm-Gg: AZFdTZeY+dGipVT+ivk28mbjh+C/A7sTTthVqeDBehfxpC+2AmjjyaXXDihb+FAor1e
	0hQc5JIq5yRA8UmOVP+3NPlfspk8oXurWG8jHqvs96oJgH3xSnoreFNKcYFSvT5CHl6LR0bZ8wG
	xHbKtpwAeXDbO27sjQM40zBj7hTwkpKt3qlC4uGJkyfmEF5PtTaghgUbrayb6XfYdDeaJE0elAb
	jrHh06wmeNwOHy0KIXdudV9TYJ4xLSiHrxIhugWjsNUSlO5sdYtqAh0AKPFC0Te8yo8O+cn9FG5
	Tq3bF7ceLQt0MAJmIOGx1x7zul39jduIRTjBMtLGAFOLSku2rDOlxy7pXEtLJKnNuM07zs9fgzv
	HoWHnsx1JXfIX5RCGwg+JVxvKaPwOwWltNjToRaIoZw==
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr96252415e9.22.1797257017090;
        Mon, 14 Dec 2026 06:03:37 -0800 (PST)
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr96251955e9.22.1797257016595;
        Mon, 14 Dec 2026 06:03:36 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm253099305e9.4.2026.12.14.06.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:03:33 -0800 (PST)
Date: Mon, 14 Dec 2026 09:03:30 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>
Subject: [PATCH v12 11/11] mm: page_reporting: add flush parameter
Message-ID: <0c63d47c27e29b21b3511d7c516437a2fda517ab.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wNSmG6Bf6qq2v4cEOkGueaZD1qQTLDu0O2JkGPw1BCU_1797257017
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: bfjak4sgm6dj9cb6r9565n93mmsxqbni
X-Rspamd-Queue-Id: D19014001D
X-HE-Tag: 1797257020-189856
X-HE-Meta: U2FsdGVkX18W0LNM/Ua03YPMoE6Wx+Nh6gFpM9MPRyow+PmWe25pqgHHnp6VlbECegeliPWaogg2cej5CBAC7CfbkRyCwPXk4UI5c2t8vyh8CA813L4YTOriBi8L42KhRVRYQkKhyGPYveP81a0CuM0KNUAlP4cFE99PDkFna4kRwuFRkygyK1F79+oU8EBQ5UDB+jMegklYvyhor3bOn3GzpwJCfOwBJ92XSseIhrWQbkfWyZpbMlxSXs7HVwmeNBLLG3oEAfi9n9C1PrzgPk4a+qVUWkLyORyzEVdCUcz3XihMH0c44zXvVmhw1751Wp/cKx0wtgRL7FSSjXh7RU7p0yjrQg65Ehz+2di4rIyhFA2EYe96+EZ/q7Iukr+6yKcj1+q/xYirua+MvnbmBSvidrQMF9zleSaOyntFWmDpvWjf2TtRuuvPMR+WQ//SLsRAa80bzAEryrCGv+rqPF7beZxTvGHFt7ujX8UkfqqHjOejQ+I4c3Z3w5gXMeRk7Q7HCtFk5CEGY7W53oM5gsy6z0yv4VVBD1RiSOr/K3IiQO61QjTwYos6qnDzjdJaAIK88ZwygMI1noa550+375/wQxss4NhOGPLtaN/IerP5ABRr6fUwl2vSuLrwTAyiGVmkWaeXlU28UHDmUqk2HtnbOIdSWgz1DMVHEOzuKNrYxcQ2/hp/lKeu87NJySrPoqckxi038a/lbxiRBAh/O+FQ6Xp0iL/9mKT9+PutE5b1MrziqLPCrTthP/qFnNZkq1gsOUej+kAyO8FSAD0xGkigkkznsj3f/eIsvk0PqONcNVKjzpDCw1dAjPeU2EHBXpFITvLIiItl23hcLcJPAooPiLv+3nSg3yAOS9+WpsgwbNGbvixl/KFEe3P0ZeAmRIV0QHsClrqfYC9vuSvhbGFUk7tegsbE341Z6lkJl5l/of8zAieK3z9h7KqJDH+3gXVFXqvW8HoJ6x2seKa
 +V0c2j9s
 P+XtlKlEGHaP+iZsfCRV1sTjIAv/FHI5QWLY3d2XjoqzZWQM7a+xHUMxay0Trqsk4/VGhcaAd6U6pxlLnyHhgu9JoKifr4+Pk6iKl6Sjgg2SIMHXX9v0vdw2A8XeY3GmNKbtju7/9VV2mFxBQA6MG19Q4TrwKZ0MpxeaY+2SoGnHPg4YjCunu0nrt2oNf3QX3+Z/mNzcVvMVMOlGA8kfdy3MZAezxFf645ZBFjxVDmy4Bp9wWFVaGObYEhvTV++/gcWmMEQBTGPctKIl/cgHElSNd3frHUuc0NxpOTllhc9vfAmmQ9IOXUGnlxxpTDE5PzI/Bf3Fj/Mad7AqlM6s9VDceee4Ka2w6QzrviHIpBrJczlBva8GtmZoZkXhJWEc0syGZTh/tLssgR8zkHkKSTvlPjidZhuG+sj4u9Udqwh0Q6gcN/aUwapM9eFvci1lwy98UO//ckSo/kdRM0enC7q0ZUKdbogdRYKbHd0QF6U2//CzlvvJcGH+uZKm+oZbepiM1eDU3t/9W/Mq65f2V4vQuOvoCTE2h0GD/KDtvRcC/1afC/RO5yPaKaZFQXakXSlYPNwYW8CNg9hKDig4nL0lZDZUgpLihrYio
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a write-only module parameter named "flush" that triggers immediate
page reporting. Accept only the numeric value 1, request reporting and
flush the delayed work once. Userspace can repeat the write to request
more immediate reporting passes.

  echo 1 > /sys/module/page_reporting/parameters/flush

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Assisted-by: LLM
---
 mm/page_reporting.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/mm/page_reporting.c b/mm/page_reporting.c
index 841dcd64777d1..31331df565c44 100644
--- a/mm/page_reporting.c
+++ b/mm/page_reporting.c
@@ -360,6 +360,36 @@ static void page_reporting_process(struct work_struct *work)
 static DEFINE_MUTEX(page_reporting_mutex);
 DEFINE_STATIC_KEY_FALSE(page_reporting_enabled);
 
+static int page_reporting_flush_set(const char *val,
+				    const struct kernel_param *kp)
+{
+	struct page_reporting_dev_info *prdev;
+	unsigned int value;
+	int err;
+
+	err = kstrtouint(val, 0, &value);
+	if (err)
+		return err;
+	if (value != 1)
+		return -EINVAL;
+
+	mutex_lock(&page_reporting_mutex);
+	prdev = rcu_dereference_protected(pr_dev_info,
+				lockdep_is_held(&page_reporting_mutex));
+	if (prdev) {
+		__page_reporting_request(prdev);
+		flush_delayed_work(&prdev->work);
+	}
+	mutex_unlock(&page_reporting_mutex);
+	return 0;
+}
+
+static const struct kernel_param_ops flush_ops = {
+	.set = page_reporting_flush_set,
+};
+module_param_cb(flush, &flush_ops, NULL, 0200);
+MODULE_PARM_DESC(flush, "Write 1 to trigger immediate page reporting");
+
 int page_reporting_register(struct page_reporting_dev_info *prdev)
 {
 	int err = 0;
-- 
MST


