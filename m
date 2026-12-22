Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88B4C606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xd0hZ9l2
Received: by kanga.kvack.org (Postfix)
	id 2CCDE6B05B9; Tue, 22 Dec 2026 11:25:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27DBB6B05C0; Tue, 22 Dec 2026 11:25:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 11DAD6B05C1; Tue, 22 Dec 2026 11:25:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9845E6B05B9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:25:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 155D1140375
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:05 +0000 (UTC)
X-FDA: 85572143370.06.0F28029
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3629E20011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:25:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=Xd0hZ9l2;
	spf=none (imf13.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.45) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956703;
	b=0jcHrjBwe+R8ic8YNgn/rM56X1N6elCLBSwG0oR2zi9InBZsT8jKDkAxsjAEku8qhDHAKH
	SdN7bmhZpHgvY2JQLBu7xMVZwVo9PurRjeXGJ0lucjkHYVd3An8EuatcKMyDCkh2g1MLnB
	5vmZ4TfOJbk0IO8WcVmoEnUEX+RUYkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
	b=sZDU4xzJQm9NZqbSsuTd5UHiLLDPEcWTC3WQdtEaVOV2J7/4fd+p+ljAZHlv4x01XW9kWk
	dlegcsNuL5Xa688V+tWMFkmxzKPGHStoCFNHxjwP4Vp370vJwAEx3Zs/nGUsW7zTr6tCw7
	EaCUi+BPDKVDZesrZk7vZIde/8P/Yd0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=Xd0hZ9l2;
	spf=none (imf13.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.45) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso817697f8f.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956702; x=1798561502; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
        b=Xd0hZ9l2joFOQgbs59f3wOAiPC5S/N16O6oOtShXHYywf1S549kP5Hg1ChN89c5pzC
         4qjdDWWtllQSzDfywLM3iuK0y3mRgEC6mj1LdKg7Lx1IZj+rnGLdp2JAROpbckHkTeUz
         ZyQXEJd9HSMLzrGmPM3PB/cpc8tFdMKafo024S38FYDgNCjmoXuFt6dYV1fapNnGVu/R
         5RhliIi8yJFI/LUKTJIW6qcJpMQNI9nXFrRic3jkV7rtkGCD50Z13QJvjU3Kveey44VX
         8gfeHtgorcZAGwExcgrpRXR3VDMIjau3sxK8sybrYB5HHIY5zpPXY4WxvxiUTQ+kKoD1
         fNOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956702; x=1798561502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
        b=szToTVFWUu+CoSM46iTjHvTU0ll3C6MQL8SeoiK0CUjGeayp8bQe0cT3Asb2AzL2mO
         ezTJrcdFW8B1iMGoPhF3Yuna+L3JnuzItNNkJ/SQtiySWdt2XOKjGhG1KV4hvhd+yg7X
         HO8qMAM6Hw8wEsvckq9gcS2/3oAxzYHS43mnOIxYUT8+Mxdnc+qzcfSvdBoJ1U51iD6s
         R+iXyRDiMEvRuKow8Xoy/Kh+mMjBRy5CFDbMEcEILiFnToDk2cMha2LQwOemgpiWFOdw
         4NI1IQJckCW4x/hQ6c2ddxVAs5SWnm45lh/V6yO3/F+EJXFBQ7jD2YKQbuNzO8QLmw1H
         145g==
X-Forwarded-Encrypted: i=1; AL+hErG1OGbSM990ycWtQ1rWNkrWNzcTmj3YsvEsxdEpDQXM2OMUpFAYmDmgcWHJUhcVawLQF3xHb8Hsxg==@kvack.org
X-Gm-Message-State: AB4q+uGF4odNmRwY/bToZFRvQFrpeN2XuGJ4h5wNvjbGs11Q93v2VAsR
	oGEY0jSRhOt1vjqw16Y6CaVZRmG/buC9YFJdrzGq9K83HrTUzolniC022VuQJ3+ScUo=
X-Gm-Gg: AZFdTZfp+CJEQaeEmxTNQh1XqdSr1S1T4YAi+lV11WfkKRr3j5a5CxdIImkuqMzFSrU
	jBMLqdWJleX91TaleNp1dFq6uw2fWQnATt2hfY9yPcOSOSI8+zYKdouKIfo6/Msi2NcYbSu7TJv
	+cONQxeXA6lGscATJ00RkcXxGlJ17McbczYoVwQGg5TeE5/tZhrrkzL+wUUWk2UPwEyOrZUrrF2
	Yc74/+EWKeZ7dINAN+jlOpwQgxGQ97MmGE6Fg/7Mn5+9LfYGDDFIjOr2fD5UN51osh6WjUO72B6
	qkCDz9R2DbmTS2stfblTm3UBiydDvFK2AieSuTsJGkpSuIiqDXtu9FOKdjhHIsX1/fBK6sBLiio
	CijBHW6EGDt/xsnVnveYutzhbq+LUDJlS/kAAhaSwf0Vx8RMUIpioWwFlifIE2Prds9D7sMMO6I
	0qAo5+znKaVa1ZZA4p1m4d2sbF0H9754eqRBTUIuFwUl+ftBvBrTQ85Q0OYOwgNxc9yAgpVYBgw
	BB8TVDsbWIw9j9aXsr0KdY4yVyIb8+sYakP0Fr3CJftC1qKc+AbzJk85olLJpkhkd23MOsEljIp
	833sYsmG3ADyhuZ7U5W6UZAVVKsm761maMDrjoPrMIRd5YDJZTu2DHjj+pxjuE3PEu3zeAw7PAX
	3Xw==
X-Received: by 2002:a05:6000:22c2:b0:4eb:bbd5:4f22 with SMTP id ffacd0b85a97d-4f00dfeaa88mr4886840f8f.23.1797956701922;
        Tue, 22 Dec 2026 08:25:01 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:01 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 05/10] mm/slub: use stack_depot_fetch_into() for owner tracking
Date: Tue, 22 Dec 2026 16:24:46 +0000
Message-ID: <20261222162451.986282-6-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3629E20011
X-Rspam-User:
X-Stat-Signature: 34s5cjgw5mpnuzyoc38khefy83ionxst
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797956703-506656
X-HE-Meta: U2FsdGVkX1/bS6CNNj9GvxLyEi1U9PBFnvHKKKGagpyxKixr8q6PtPsva92aovfSlgAWcybRXtwhfR6fwe63BSVQqc/96WrvUX+ulf/aTU5XvmScEZNIPHnX2C4DOu+VNsFdqUToouMdMOCJM9pw/IqdRytTiXR/5ugiDGTJFByHChsttugN28l8dJezBK/WpKZB7sxwslFSeIkkiTFx10grF/Q6mQGZIEjYLj0+aVTOrm09jXRBHd3THTFeL2Km8eHsOkUjbgXec+9+7BLrue/xGWUps/pR1Ryne1f5iWnV9Ee/OAF4ZUr2bVXO2n8pAYTAThFJLcT5fekkP7byK8YsgKuBEMEOIReaO7Q0/TKArAjDPzZy+srpXFl/q26yyC3T9TZjwJ2lXC5xr92ZaAa+T/wmEslrULBIp6qFPkq/veuMXmgTHqr/7S+M0Wa8tsu4cofD6klmgTk1TO1vceBDI4Z+uH4r7EcqqzENwP7BkbYv61vvLqUFMy46suAGFD05u2L6a2q2dza4B/diXEtWRB/K0cMStZOiBW0XmaoXFcpamZqXaKJHVQt5KFKIe4x2A5IZCWdkBdxUiRCF4COMf6c/Vf9XYB1vQEIn+n0bpm5VPiGa2Rh2vSCCFc5LMADsvYyQslfIknBZ7R6nvBlzvtB020VX2GKf+FGFnU8geLeegT8A9J0BDqAqlfdh2/7sqR13cIMN3BanteBd01TmqwQLSqL758uRj7DfzjuqlTTOmsgMW1qGLGa2pWJaeBMHBUTCXemkbtLLxyWVtQ+YnSPRTidhTnRpfCYipVS0YVXeszRBEClMR0ebXuoPyGl2n5pMiHBiVyVLdhKVGfODOMhC7L+wgVJD1cGGlxhhc2Hz10jALM0sK/eb54nBp+Tk7UK0camQz8VJCGwBCpMEJNQcjVv6VwHt7emH1OYYyB7CPNFD9yfonyam0z+NOtUnIsXwKs8E7mtwozz
 mIG15HtR
 LBY59VQzsGQ2WJt8ZbP9OlABG/4Vt91mVKOssL9dn0mgSaedABhDyqvhSafrgO1/jpNdbWS7f1uA4DQ0XpkSk0lI28g2a4v4VefdjdmVmlXT+QrW29/VsEebcOBOIblS5MU/coO749xQXSJIQcYl1Fo98eT50uV0m3zVO43tnkw0l/o+gYd6j5TosdSp7BXjJm+wGK+SnO2x0WCFZlZLgN33bv7x2SuquBe0/rz01ySoUvJuYPTYTAccBzOXY8/R6754KOrWMU7jQYgiyHWTagdSbc/tILlwNgwptwrRhg+m5cDAPHFMd9elK7W2V5g533hIwAGI9YoVTwglk3YSOYY3YfCqac5aclVgKZeILVHxF1x1r7syMmrKO4mQbzQTu+zSDxlq25eN0VgQbHWg7DRZcwOY7PqXSgjDUZuQR8FKEeBawM7q5fInyG9XunDFlwc9DhLEPduiM0ozcRu+7WMWKj0VJnHjvvDosHI69XokVNjJ3my7KR7q7W0XOTyQLz5P7YNb9SAEqaeDI6x7lMgIF9IGTMpgqrsqCqoB+Csnb5bB9VjuPjW3irY0ll30xTi7071CG3sumZ/zSH+4gprWZZQRzjtibuzWez7cpyN6YAV24yFRAlvXk1eHZIsXJXGmFtHOPsO0LQuE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Caleb Kan <ckan@cloudflare.com>

SLUB owner tracking stores allocation and free stacks as persistent stack
depot handles. Compressed frames must be decompressed before use, so
__kmem_obj_info() and the alloc_traces and free_traces debugfs files
cannot use stack_depot_fetch().

Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
limit and debugfs formatting unchanged. Continue
to copy or print no frames when the fetch returns zero.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/slub.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index f6720b9901486..98c8bb4768354 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8343,12 +8343,12 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 #ifdef CONFIG_STACKDEPOT
 	{
 		depot_stack_handle_t handle;
-		unsigned long *entries;
+		unsigned long entries[TRACK_ADDRS_COUNT];
 		unsigned int nr_entries;
 
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_stack[i] = (void *)entries[i];
 		}
@@ -8356,7 +8356,7 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 		trackp = get_track(s, objp, TRACK_FREE);
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_free_stack[i] = (void *)entries[i];
 		}
@@ -10046,12 +10046,14 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 #ifdef CONFIG_STACKDEPOT
 		{
 			depot_stack_handle_t handle;
-			unsigned long *entries;
+			unsigned long entries[TRACK_ADDRS_COUNT];
 			unsigned int nr_entries, j;
 
 			handle = READ_ONCE(l->handle);
 			if (handle) {
-				nr_entries = stack_depot_fetch(handle, &entries);
+				nr_entries =
+					stack_depot_fetch_into(handle, entries,
+							       ARRAY_SIZE(entries));
 				seq_puts(seq, "\n");
 				for (j = 0; j < nr_entries; j++)
 					seq_printf(seq, "        %pS\n", (void *)entries[j]);
-- 
2.43.0


