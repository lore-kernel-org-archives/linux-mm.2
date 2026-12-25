Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF192606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 19:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YALKicZc
Received: by kanga.kvack.org (Postfix)
	id C682B6B00EF; Fri, 25 Dec 2026 14:58:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C18A16B05B0; Fri, 25 Dec 2026 14:58:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE0966B05B2; Fri, 25 Dec 2026 14:58:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 882F56B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 14:58:10 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 96F9E140192
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:58:07 +0000 (UTC)
X-FDA: 85583566614.24.21C09EA
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	by imf05.hostedemail.com (Postfix) with ESMTP id DF7DC10000D
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:58:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YALKicZc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of vikingtc4@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=vikingtc4@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798228686;
	b=YreP5iTfztwtzo3wNisahIZu1A9h6DyqKnLSdhRclrIkUI6M//47NaBwKXhZjN13KhaECa
	0mBFuiNyLoeo7TJ+bhXRVIG5OKrW93Ta70dnaAx+C/FYELN1Xc7Q//Xg5K8KcK9RpyWRU2
	CIvUH+jq0b6gix/+t4zAhibX5FLbp44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798228686;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=1RHmXfeseM1kwDEXySmv/+NcE/YZ0kPergw2RXcstMc=;
	b=TAIrUqno1RY1qMEuYA0+NTNsr54eTXPLhCJTNGId54OOhhQndm8veJRjoA31Xs++FAWktK
	oCmDLGaJMPFy/mg13VTpvh6k0zbO3FT3YR5QjARas45GPLTB2SZg7WW4jPNAhM6KpPVuPG
	D0sPGCrkuN0cKIXbw5znYrvhplK2s4M=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YALKicZc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of vikingtc4@gmail.com designates 209.85.216.42 as permitted sender) smtp.mailfrom=vikingtc4@gmail.com
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1630193a91.2
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228685; x=1798833485; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1RHmXfeseM1kwDEXySmv/+NcE/YZ0kPergw2RXcstMc=;
        b=YALKicZc9XiWriMWMX9ikCnsSZ1Iq6nROwO5wlm2JAbiaM1pX4fuNOcu1bZf0yMasv
         BR5JYZQXyvavLaiy5MtaokkKLCMVDm5ypZGyKJZ94Tda0rhM+0t969fNJg8FgiMgAjcP
         rDDd8+KroC5Pu8FScusMP3Oq0eVOymqnBXInmRpNDxNwbUPzjc7Oo16U2EvbsTokaj5X
         URu3yPasEZ3I1qvcERmWCmO06ret8vrgF0oaA0636Bt3WPLwZSEYF0I0FcMrhXDALaNT
         BgicvjBXiGiFp2lGO/16l3A3Ge1qngdGaxCQFxPz88R9X3fwkzIGBkSVaqs5HWchL04E
         vclA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228685; x=1798833485;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1RHmXfeseM1kwDEXySmv/+NcE/YZ0kPergw2RXcstMc=;
        b=sjMp9TPGx4H5XIOTFX61yT08gMFWWmJidSBXGqKreIRdNSG2yRQgW2UHMYNDYrLbYC
         XS6hzukE1PuyGgOvuVD4N80NnKIjeI8UNjKND0g8xyjgBVuXs8kCW23NcXxF7/Y6Gpy1
         ecvu+HFszkbev4xExA1qZ3INQKQzsBho+KbShnzSSQH6NcwerOsLBFJkN5N2yd6U/RH6
         KncaInZdihLEAnJcQ2LucmULEQ4X3epDoMXGrlsU/rAGuO7UGCXjbx9CpvMeFxuxLFbk
         P4Ec39xpGycfnitWs047ToXofL1sDxsZeHKAu9PqcV5LLSEn3y00OFo2IOo2NfUb7xsq
         EJkw==
X-Gm-Message-State: AB4q+uGBSCqKqNCMTPt2y02RON1QbrBaP7c/wVS6ODkKddTW0bbmu9V1
	OU9uO4HbhX5j3jSN9SrHa5IYzEWnFqPFDmA791I7xx7C4DtolD2xnlAO
X-Gm-Gg: AZFdTZe64G1wVDDQ9hwmgG6JoUFrPT6Tjdf5G2cMURT5LxS6hunmiZP/QF57SatOloA
	VcOWrETKLsrTbMOH0kFzzEgyn5LcggfitrqgHpVTYuITsb4ersSF8vLrmj1Ipkz21/lSHbqgwwV
	S4oISBHOnuYs9xB369vyCgBBCUwdvivOiq96xf75XELio0OlhKsVztyJYs+gnskgwaGuGvNufl5
	VRjTFOgLHEW3haEZcrY1PY5T1yo6Rc1OJkDOYMuwjKfPQn/EQskAaPzgseXd5ksDSY1B1UqkpZa
	wX1iMJ4NTutahLxhQ1Ecrdk94goJl4OArX0zYQSflY+zFRUn4ATyRCFkZQSeXkBFHnv65TLxrr+
	PFoWRKC3xUnZcuxpSQJW6qBxkWxyST1HSlo1CCqv7yc3Qd+KKpv3EWPi8GYiWEj2vaGlcCBU4De
	7VaYe4KKaOYrRzXLOKve+qMpA9a54C3l5bi4uRPnZmQPAYz7w3RiuarT5Kszo9UkROfmxMcMgnp
	k8MrHZLc6Do/HbFGnclO1WFUaX2dYz7bvqqPmMWBDItK+x/sgTHauWeZzhvdp9LQgprD8uZ6ekl
	4xiEO5r+Rv7SUQ7bP8MlB/coxRXOfdkH4pUTS8wuXpyP1XHLpO6nOLvYMgyeskHgo1Y=
X-Received: by 2002:a17:90a:da90:b0:3bc:5228:73cd with SMTP id 98e67ed59e1d1-3bc52287454mr375305a91.41.1798228684542;
        Fri, 25 Dec 2026 11:58:04 -0800 (PST)
Received: from MSI.localdomain ([123.19.162.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm21305087a91.2.2026.12.25.11.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:04 -0800 (PST)
From: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Jens Axboe <axboe@kernel.dk>,
	Nick Terrell <terrelln@fb.com>,
	David Sterba <dsterba@suse.com>
Cc: linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH] zram: update max used pages during recompression
Date: Sat, 26 Dec 2026 02:57:21 +0700
Message-ID: <20261225195722.458980-1-vikingtc4@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: DF7DC10000D
X-Stat-Signature: mpah8xzy4c7mt13zg1x5sshq4gqdnxzu
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798228685-6949
X-HE-Meta: U2FsdGVkX1/Y2sBbuM9fkqRVx1pNUeSm6roMFWJK40OVU5xfMz7f/+tW2INfByCWcTWd4mgpNCxzq1ApY9U8yRdMAxJvSXvklggkAPUmN0+kfiS9edCYD99WafLKtcqLR9294cVYTL2VwZg+rVCxLz6FKykBv41JQjOoH0ACSAZcHrHiefNtqrIdHHmVZNzoFHkgrMa8Gm6nGL2rdlCuyylKdQdWR1dyn3UqUFZlb89taeGWOICmkWFZK8zPM9xR5eA+6pF/vi2+MenTQRQILVOeF5tHAPB8D2JSHXI2UbPrcwFtFj+1DqnoXwaQaPhfL7M20ggQil20ifKgsUpa4Qpt5wMpT2l2P7VKZU668j29ZwJKbTqMLaE0pvWXC6imd/S29lPSC6/0i8PFD8jCw8IKIMzpSBppzBYnoyDtyt6fVmG2eNB/AjkGHfi41kVhpskfb3VJTA9K/wg+zE9ZcUUxLZqz3/onb3/sxDQtrjxeSU/XncUSmv+gbmRPezQJ2P2Y6j8CJpGGtzrugbbqsDAgH+W7p0sJHarKY262sKdovBruyTB35X3C+almtwRPU/hHu6xfp01ZTWJsZDsUUVdZBfmpuYB0OKZSmwEbKIcKJ9u63pX+xZ3AU4Xr+m0pEPLJz4J+5j/dHn3DsEXXDNwtjlxdfhgMqlztKnYrHEPQFURsVugzrYoaU8SVNx3350sFYYcGA3Dz49P6LDuwf+Uorz9eFCQVrVxgc/WvwQ7EeEMR2yXg7cyFjSxPlUixQA8R/t3YZOTShmKLHVEJTp2aPVn9wN+p5tsLu6wxcrU6u+v0ic/MI5UM7OdOq3gi8Xd/TI2ga/83rGWJZrWc64oRaH6gS2q2sHbJjpVmdgmIubAuEJ8V4x4ZVDr/fRlaQzZfccR2Db8vZ/uhTn9A/Bx0T0ZI7dCawn9zQOccPJ1Yyn9O1k6szw6Y5rJS0jMRIvrZSMsN0ZauOMpyKOk
 953JUdjt
 T4xCmx5coFvxBsSrLObC1BgGYUxAjT2EWtiuig31DOgQG5TMwtBS140KE4ssZfwNY1hI3m9QCM0oZHa2TSUv+LJDUoejJ2DDmttRtrJ1/qiI6GiNUIqJtZ69XAHmuiscKdDNrBaM/dYrXjlOc9kwWYmtxGFaEaGMCunCDSGH2soCCA2i1Gf6AxYUy/YGDvsu3kWRzfpBBvAgjQ2Ypo/y97IVgG3Tv6Yn38XvauGveoR3jBpCwysDt2uBmpar9LgSzuxE26mSryQRD4Na0I+Vfe+SNP4hlORo6/JEPvMGbJDVSmS5bDrJNiz/uZwLxXGqUmkmIohKXh9RrW6WvIJEtyuV+o9H2c6kdhIH707YQpPsklXb7Vd9MvdI78KlF5Q91UkXj2raonBKQGYpNdpfSw5pZgmSVD1sj2KudskQ6aFMSt843+oaAcpNztdO/UBFpq12AKke5T283UW78s3pFXkdpp7ApFD7h3AGRcUq+tZwc0+tOX3Uz4UqLXvlAQJFyn9hZaAIvMMrCM6+8q7BN2DLMyB2VX0a0sFMIvOkFMaIDPPFK4W2JdlIVk4GizEwkPua25lHU3o9DC7BnZlYJ9ABzKfnxq2ZccXdS/WoPy8pbQ78l3/S6RYybQ2u2cHPAZs4R
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

recompress_slot() allocates and stores a new zsmalloc object before
slot_free() releases the old one, so the zsmalloc pool can temporarily
hold more pages than before.  Unlike the write paths, recompression
does not call update_used_max(), leaving mm_stat's mem_used_max below
the actual peak and, when old and new objects are packed in different
size-class zspages, below the post-recompression mem_used_total.

Call update_used_max() after zs_store() succeeds and before slot_free()
releases the old object.

Steps to reproduce
==================

On virtme-ng with a 4-vCPU, 4-GB VM:

(*) Configure zram0 and write 20 compressible pages:
    # cd /sys/block/zram0
    # echo 1 > reset
    # echo lz4 > comp_algorithm
    # echo "algo=zstd priority=1" > recomp_algorithm
    # echo 16M > disksize
    # head -c 81920 /dev/urandom | base64 -w0 | head -c 81920 > /tmp/in
    # dd if=/tmp/in of=/dev/zram0 bs=4096 count=20 conv=fsync status=none

(*) Reset mem_used_max and trigger recompression:
    # echo 0 > mem_used_max
    # echo "priority=1 max_pages=1" > recompress
    # awk '{print "mem_used_total="$3, "mem_used_max="$5}' mm_stat

Result
======

Expected: mem_used_max >= mem_used_total (110592 >= 106496).
Baseline: mem_used_max <  mem_used_total (81920 < 106496).

| Metric         | Baseline | Patched |
|----------------|---------:|--------:|
| mem_used_total |   106496 |  106496 |
| mem_used_max   |    81920 |  110592 |

Fixes: 84b33bf78889 ("zram: introduce recompress sysfs knob")
Signed-off-by: Nhat-Trieu Huynh-Pham <vikingtc4@gmail.com>
---
 drivers/block/zram/zram_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..69a143e8ff6a 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2582,6 +2582,7 @@ static int recompress_slot(struct zram *zram, unsigned long index,
 	if (ret)
 		return ret;
 
+	update_used_max(zram);
 	slot_free(zram, index);
 	zs_rebind_handle(zram->mem_pool, &zram->table[index].handle,
 			 &zram->recomp_handle);
-- 
2.53.0


