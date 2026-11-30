Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 379F7606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MBKeHfVl
Received: by kanga.kvack.org (Postfix)
	id 0DB786B05B4; Mon, 30 Nov 2026 12:03:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08C736B05B6; Mon, 30 Nov 2026 12:03:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E96DE6B05B8; Mon, 30 Nov 2026 12:03:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 81B796B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:03:13 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1CE3F140B3E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:03:13 +0000 (UTC)
X-FDA: 85492405866.19.E945434
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf24.hostedemail.com (Postfix) with ESMTP id 67645180026
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:03:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=MBKeHfVl;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf24.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796058190;
	b=G1/xgA3sxFkf6IQLzTPcgCMtBtROTFkGfmoz3uzbTblLjCE/Os/SSYpIKZ3WkBrNrB1DUP
	8hoYmsI94TwsDFYZFQRyTm9b2gKS3LGl34MaJwN4/Ne63YiisOhZrz6Tv1CuM/Zn9PPY4F
	XgHyMmHrPbxDTmbhIarLt4tFRDw9fMU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796058190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
	b=E5EzIs9vXu+7R1Fnh04PWqCPPlFpnew3DJNaHrM1cDFTC6NnCTN6O7JRyUxqNymUOLxR9e
	/BIMlUJXFlIk1fyz5Q6gM8FlsiIpn5lbBrP5IpCPMvXwalLtQSDs5xTFdqWPszSb2UdY0P
	M9L5kNqqcz5lMeaBNXFngecQhCnuj5I=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=MBKeHfVl;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf24.hostedemail.com: domain of mst@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
	b=MBKeHfVlcRNAnm//uwRT5AcZf0Y7rQ4FgPPdSsOwLJlaBuNkWkQ+oTdpczdqbLzY/oIHUS
	BPOrybT+Me44THGW8p7+5dK4Hhvuh+WHu8HlWWk7c33r9IQ1gW6iNkrd6hZZQg5uRm1xYl
	CNtslR/tyonIu/P3+bz+n2zB7eXWDM0=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-QJzXsJsqMZ-0_RbpaeqeTA-1; Mon, 30 Nov 2026 17:03:05 +0000
X-MC-Unique: QJzXsJsqMZ-0_RbpaeqeTA-1
X-Mimecast-MFC-AGG-ID: QJzXsJsqMZ-0_RbpaeqeTA_1796058184
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so83296035e9.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:03:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058184; x=1796662984;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
        b=0ZCjRmyNA4wXNq04XmV5SWl+1PklFTptfHjvFC499dkC7tf9vUlv3MiG8nUhnfbhDc
         oDS/Xe2vuRG/bp/8ZInfjG1aSZuVbJVrBK7K9uGq1rXd6QCWAPw+E8ay87chKYySWFET
         QRv0Qt2qEe4fvKM8Aozfw6nhFOP1zRODDRBWScWR/6gb4b9j1HtcK55pjHz95rC1+KYB
         MA39lrtA4PpkxPruBsePT81y+u9WWjRoKFgWromI0f77m55pgb10Uhkr74mE/MfpWnV4
         oaUOMOnCW8h40QlxZu9EtsI7wCkmnQ9DR6g+lUxceAMhv4cuTrNQ3VP8ael45YkhflP1
         sTwQ==
X-Gm-Message-State: APuU4Z+nmIbyN4uLbUc20e39JoZ4lg8uzOl84YzyLcYqQp1gDraTDoOY
	9vJKm/m9y/6Ymmqh8sZthI95cSP33N1pw2yfyvAMNIrdaP/mlTbQ86zCdNeAZWOqpM/fpNfYdrr
	2OfJ8BkTkwesGJCjhKbVTDXWxlvy2IbPjcDUjl1/2rFxSq3p41GPy8OQ1B4xRCRAeni6yyXhKYg
	Ra/ajfTStn8Lf7OGdwUOoAmwuvzrJung==
X-Gm-Gg: AZFdTZcLgvtqpXtYIB9UhJyJSmgPerqN9mXAStxL5lIwRXEQ9uOYA/eowUE/aLfqWYo
	3oNn0qbEGXoititA0ploK0AzcQ50a93oA1PLs1T1LXGZFVkjj1x2ZwSiw3w+30iYFI/ag1XxSow
	YPYpHExFCsxyv0ubGAZKqxvCTY7BzbriuMufNrxHoe88nhfbEwZrkK3dJnHwtaG5pJvS/FUueqV
	y6GBRr1FxIQR3YzIqjSmhvHBDe10aTLxkPpAkTna1IHX1sZ79YCaIjTk4c+0ngp+5rc/gYlqj69
	tWb25UQ1zwCGxPxQbV6lDKpwafzdl3FJgfA8sw8DSM1vslCBrEd/w7x4HsvEWtKqneOWLJcfdX8
	SI+G6uPr36tMgT18ye9pt58xnJ8dtQyzbc7nROq2wk/8=
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr722298815e9.7.1796058182703;
        Mon, 30 Nov 2026 09:03:02 -0800 (PST)
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr722296265e9.7.1796058180611;
        Mon, 30 Nov 2026 09:03:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm43869135e9.7.2026.11.30.09.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:02:59 -0800 (PST)
Date: Mon, 30 Nov 2026 12:02:56 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-mm@kvack.org
Cc: Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	linux-pm@vger.kernel.org
Subject: [PATCH] hibernation: clear PG_reported before saving image
Message-ID: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UPPwM6TfTdM8BaZpUXKskhBeiKJMqYB16xmiJ-Z_sZE_1796058184
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 67645180026
X-Rspam-User:
X-Stat-Signature: 7xsyhmbsuzfgshu3zcwy5qhph4fna4bf
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796058190-174976
X-HE-Meta: U2FsdGVkX199hLoqx4kOZoqzsOkr6ZEP7kbamik+FnB5HHBdNq9CXWJNQnW7hOCe6atJx1mtxbAXSpN6C2a+tD6ZhvADQiA3Zv74FPyupwS74U+NUT5tADDCUrGCRIBPOiQZjCHqPnvuEhT5dwSPIfSTiXcu8ZR5F+6DKjcfDVcM+8//mb4ew1u1dB3c6gOTWbkNsFaxRtatKP5gzJQeTwzNGChiz/ZbYrNyKKFeXz07xTQDAJ6GqDq/o1KlkHPTrY4cd7EJmoaxgp1vnHeU5OH633hZq/9VlCnr7njrv5mUR7hiRqz7H3Up/O9KUDGZjYa9QDjEMpn33kHj8REBmNoSYWtKbId7cNgsem2p0uKK1up+78KM5//bXp38gFqVoFFtcWxkgSfD6cFBwAOGqagmDMfZ2VJWSMVHWPWZe5aAA13WtM74m7kp+X+UFUN97PvF4+PXo0WawiAHJ1pJsX4M0ePqAf4gMpidwRcnsWsheIht9kDpL9qqRJ7vOk+Yg7DKpuOs0NV40d8lW8vkFJpD+R6mlGsMuj4L8eGYe+BdbisuktkpB+youJJ5+zUYJTh1tx2CcMVDGO3GuNT+jsoXVxxPlQzMjy/9RdnzvzSVJzl+EeKBlLECAvdwTm6di5d9yRKkkssd71ID/Q1ZVs9lCnXQujnQn37MMr6gOfY1XRsWdz7MW8nIxMgPcxTwbgZLlxo/Ml6vxV3ULnYac9X+0K8l7VEn1tKpEhCFkV93nFMXmJ8RMbuXYvGr8MvN/w3xiGSDG/6ajd6ezrsNYnA6ZTnc4ThbsWvxC0AOpkvqmxO3rwYSa7yHhMg0DAp1jBa2vpLF28/otIj8toP7d8FQn9pf/EEpHZdbW6CrO8TvK7XeBm42FzI5p3npj2lKWlh3IUykE+QRD4dVRm6ISJExxUJw3atgLI0cZ9hFjPp7DRBQtyTA3t3iospiYJWnz/vzJg9+K01qzQ5LGvz
 SM/MB91g
 a7dJtPIf8P97+oYLcsPHZyVidCaseQrEGSGaKYqFVw8P6lfZvGZU8IaMjyFTAUXo/yIgAZnvPy8E/jzTo5GDHPIP5YPET34O5FhldeWei2wk7grbH2elTFO/+hy2X6r0hJnkzR6VK2qruX3wonws7/gf5QF23Gfdps+/LwdhLT5+xV546xfYjFVGFVvOuvs1CoDQs2PpEPE05autvvRD8BNTsbjzc+wTY1i/ND0N2HyPKPP2S7dB7btjbyko4BUkBGp5pjIsJZ68b7cNEF/ozNQcEV2gcsF8+youctYEnhIxyAmKyJR07WEhGpVTq1dxMGtbXIuwPQft/rIr8H9dyUkYAIYuReCqOYdopqi/th9jlcYIR/AvtmrqNsl2vdsc4oXrfwZGmgIYnqumsB7Gz8HUD6QZh35ovtx4faHCHdDgkEGwUMQKMH+oShb/0KAkN4TRcFQ3DLJelTqFPBH17V3q3+rhZrhIkXBf3pFsK+01UYQ9tDHR1GeRXQV44K7dT2TWBAcTueVFhGcf2ANSwQiw57qQPRRelLii7jmkHscDbi5Hk0XvJG0xMj/BOZgZ/rPVM0thPtkLIv5WrzUyGVsZqn00wOcLGsgpZ45nyovM0azl7uryTyOaS1Lc0NKTRZIv1YPpOyyKdK3H/yNLJHu5o2LVVwQmkT+vTppULhEWePICWu5gxOna41WUSbYucJhyx5agp5aSmMM/CKhqq6QBZdmDOXvaOf84g243XhkhAOUlb+5fFVKiq9kzKSRXP6ZNsTKUwB6w4WOWvnNWDM6LzxjHKaCqfITQARIHCd79utvjDIExiV9lHLnZxFCGJHEDIegK1ney5+flHDgc6ERtFCFS7YybWBfG5K6GS2FFOwsJvcMnXjzCagTtVo1DfeeWPK84NBPulg3xhuGiEGXD84HT3YRW8yFJk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michael S. Tsirkin <mst@redhat.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 kernel/power/snapshot.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..82775e91f79c5 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			__ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST

