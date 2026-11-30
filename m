Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A372606A336
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iKFpZHqL
Received: by kanga.kvack.org (Postfix)
	id 21EED6B05B2; Sun, 29 Nov 2026 23:19:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F6B56B05B3; Sun, 29 Nov 2026 23:19:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E5E26B05B4; Sun, 29 Nov 2026 23:19:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D6C7F6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:19:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6EC1212047B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:19:28 +0000 (UTC)
X-FDA: 85490481216.16.90AD583
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf24.hostedemail.com (Postfix) with ESMTP id 82FB1180004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:19:26 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iKFpZHqL;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796012366;
	b=APaOSLxQP4Kmw1RNtVzrbrrDEgmHlf/WOcTBxdl/c72uv3EKipbbX4AGryuPVWS9Q87+Vx
	EkqIdJNzKpbRLHLhGBY+owNxM9QGLlErPkuO1/3pqIfw8to02QbBqXsoDNiSms3ffOMAIN
	dOKBFDpGPIMN8UTimY0Kg3qTdn9uzoY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796012366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
	b=4vnsKFTNEWu+jwm7d8olQTvZ6ocZPIoZ5y1lxiXt7ennvhFxTWs9sXIeRqv4/u7ukeWUU7
	QTIFUj9uBwbX3Iup24bS1CWeQqmiLtgeJZemLrcV3/4fULK9QrFj6gulgLOk5Ojx4hvaZ4
	OK1y0cYAfRTQjKQla3u6WFu4P+nexBY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iKFpZHqL;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c24619b19so8485633d50.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012365; x=1796617165; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
        b=iKFpZHqLRGuED9UFatEBygaTakbxUnS1Uwjuvton1dHJWZx2SrI5Db+ur3g5zPGQTV
         InM8ni6hfmdnIgyDcYQg6jv71WamSWXeOHMl8dgBBbwoH6w4vJtHdPXc9d8mvV5+E1em
         NnKwtlWvjEU0dCjz/v9en0hfFXYcvr7kKa68Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012365; x=1796617165;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
        b=zuArWG6nPg00UTGIGSebDzCV4nEHwnIqGLt86UHQF99EIVRVFs3OI4TTym4ICQSDs/
         BcDGn/QYRJSrkbc7sXzMPDkXhlKGSn5YBI8ZXHK3u5bHhJfL6arwpBU1hO2nzvFaDbaQ
         1t8bHlqeALSLkHZqVEXw6r3hRUdciGrY5494GpmG7LhJdqeo6yNlMT6vG7Bt3EZC4gx0
         T5emiesigFjcA7ib/8b0IhwDv8fNytxImIo3VWKW/+clM2pSKhn9NzmOZ+DH2Urbgefi
         7znbrkvvUCjxwf7OOxzRi7/D18v+znUg1gpDpza3UNbed1yVzgvdR9S4F8EyGzMrLfNO
         YdDw==
X-Forwarded-Encrypted: i=1; AL+hErGXFEKR6A5ByTjj+dMmlttGf86KMWsDX3JL5frb0ON9ZmoWJSK+ZOYxN7sIWrsETXzD14LjCUml+w==@kvack.org
X-Gm-Message-State: APuU4Z8HBMfVcU3kKyEXCj9RZw79bRbYy4mnAyX8XvmhHx13BItSZfSX
	R3C2emOOH99V5+J1+03FmN0D36s0k5FBKqiEH2ag/GNqZhkADOxepdKBD1e5HPeNA0w=
X-Gm-Gg: AZFdTZfEQ/xh8F3Qawu1ta8APUes//lipOT5zg2qRJxT0rbuOr5DGUxxGYTuD0B6/se
	5pYS4eIbDGRHi9hobokQFzgaxqLksRJZ1CTB/YsRecvyw2nN70h27ERE1WHeErZyGWnRbBSLgxb
	ditSwY5prNitiwRelrDSauDlv9H2f15d9d9/WrW6FBYipi0dRJJzo2iCA4uR6ZSDe2iR5AM0ap9
	xST/HWZjX4fPFbEBEJg4v3B/Z4sQo411yJ7Onh3QSXxR3jFDoU/lo2fBDWno/LPgLAGvtTJ8zPM
	O/wBSD6BfkgQGleKOu0S3vdtZFGd2GhFCVI9CripTB12PeTqZ5NhggIhUAVke/VUexPI77QT3Av
	f4bmlV1a+NNSfr7+ulnb6rVvJ5sXOCcp9E5/VUAU5NWpfzBKRonf0srXx3e4ZDWmciU916YLxzF
	31Q3FFF62Hl+Bqe/Reb7r7RhfDH6TARbYLsq1x+r53MZt0XA0iQjZ0hvHslvZAQ/EKy8RNfjC57
	bv5i4/sLDmF/sFU/lF2ahQJPIzcdBE7Bq1PwoNGgv5T2vdM4wUQhAbUJ4n1GIy2F4lJlnJivBl/
	pcuPk+oYrz8iTGc6/OEdItemAHshndCXEFhJI671HR1SzPmMofjOC6bk/hLi3Q1c5owB33Zctm8
	jp+cVkksSaYn107RWDpuhiAtrDs6FsZGoEX5ixW9HAIr7xWZJY5+jds4JU6Q5le+/7vtXhfx5f+
	8uc1n7DU/UZFyZb53HFN7moe/FDJ4Q/RWwCDztcuhAWlPuAeXZJ2R+I3kg3Lv4OZ8esdTTHL6up
	yCSvnjn1eUByCCtd15D7zM=
X-Received: by 2002:a05:690e:5d1:b0:67d:bdcc:4236 with SMTP id 956f58d0204a3-67df449a6a6mr9559140d50.75.1796012365490;
        Sun, 29 Nov 2026 20:19:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm14604613d50.10.2026.11.29.20.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:24 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:22 -0800
Message-ID: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
	zoneinfo's cma
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: j6kd5aa3p9498756xg4pwq8z15egsfra
X-Rspamd-Queue-Id: 82FB1180004
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796012366-597080
X-HE-Meta: U2FsdGVkX1+cC5S+z7+ksbrgr5DTu5IAUfM+0QC4ZKUVZdSDn9voxXniYNYx4/9MZ7nCpxhuVFmpMzhAMpORmnFxE9gu5uI1ZGZOIUHCUkDTc/qJO7hKiqIQ7OEt2lmyU4ouqt2D6u00SkkyV/THk1xUNqutmwnLbQxt+vTLC/OpM70+Ht/eQygMPae8Woyf3j61NImmSYmjfewfrt8LN5HhmSAGq5xPVHALMLUVsvIeEaujnMtqekpkSwcA+nlgxWzej6oqy3nazyfGl9EEw2VJ/AqcQiB3ncXSBj4wLVK+8T4QwGDWHkfFXmQMkd3OTse7uOfEzk/3M36aPaL1i8G2G7l682+QiTtXKDknIXvHKNnGWjse45giqIitKTrom3JMWZ8rB8RW2oEOvEcI6DnHc13d2R2Z1OdcsDOhfcpt4C6uMx3ab6Q3VDWZ+rgvDlux0zyuO3IORuF8z9zjEA93myyVrFXGvuFAb6SAlmhBaCWiZjCEdWvgoU+OFMFBkq01KN5JIAfc8u/yNb79vMQ5nyDIKJ4wvgtO2w/XSQX/1UrMb0K6zlZzgMrQTwCJGVPE9j8JvVghbWpQTyp6cX9Mr+XApj5/EwZs9O82seb7liyLlDbcIszowkDCDRdDtqRV2tnc0Tea0Pi5WapFeFzHg54F4qSlP+5zTxlHuZqar3c4fFvjME5t/ZJNnGUTp0vr3bvvZq88YFHE8g+oRazdBAlOoz5aS222gIzl3uJjf+MxXKe60BEfYgZUY1w5Z3ixr9intCgJr6ZzqtydekUFrVFr4F9Id8tWYIj6JQPpHuLukA8PP2n1XxmYqgWk7ZcwNHbdZk1uFWokm/oehw0hCsQs1NRKmkM/aVDgrhPHuxNpjG6tqhRvrOqqks93ECGQDm/DSmrmprOLxSCYbpdlyJ52a/XdzCmxBSu4hztQJ8C2QETlHsf+IkUN7vdPoj88JAofOrp5OrpboP9
 3uYeq8lW
 h3p6priKGijKig5BCWtyBuUJpc6V7NTjbYptO9tC5VwZNEuK27K5epIIEA0IF832y73NxF4IOxL+C7ipQs7BXK9NVKXTAzb448aUchljJQjwWsV/5qGtLlNxSvNkn6taan23+7YP8iGQR7u77qaEOtxwicj98VtpRjHqgIPFaLtwrTBl9J/scdIphpXwVxxXAH4hTWj0noVvfSJW176LUim5zzQSLF0ANQciliSoy3VpHJMixUFkjBAK5aDt9KwuhUAY9N9IjxVf/NHlqgTeYy44BayW54DHKGFjoD4ua1dzgn14EOzkZja7UItjNTiffMQnzOVfoQ9CSOgUPpNccdyT23HaPveJpqEVCdX+ejbCt90Udc61AnGiJNPJUlSsvipriJl2JK7OszNUTsOesHuDYLSciN4vuVFuW3OHfZopIpsEy83tztz1ezN9xXtFbQjWKGhgqlkMR4AHRR76G3vwSd4Ka7rU75IGISkD5NIDop/S06GlgSISrAnBx3DTr4p+sLGOZQxdE6FML+lyjI1hVFsjjq7G+p3PU5F09CJz0x+3re/Y2c5xcAFTWxwhcovfNmx4atsfNhVqSW/KpXRLAoVPOvsNRM4WB6Vi6lhZFGbK3SaIQZEP0Emjpfj4kdYov6UiqLs1EibrcU6mGTPol98wzxTfjimPx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
so its free pages show up in CmaFree, but two of the CMA counters leave
it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
/proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
kexec.

Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
kho_init() already does on a cold boot. Patch 2 then adds bootmem to
totalcma_pages after both kinds of boot.

After a KHO kexec, part of bootmem is still held by early boot, like the
kernel image and initrd that kexec loaded there and some of the memmap.
Those pages are counted too, because they're still in MIGRATE_CMA
pageblocks and some of them come back as free CMA pages later on, such
as the init sections and memmap pages freed by hugetlb vmemmap
optimisation. Leaving them out would let CmaFree overtake CmaTotal
again.

The bootmem added to both counters comes from kho_init(), which runs long
after mem_init_print_info(), so the "Memory:" boot line doesn't change.

This came up in the thread about making bootmem visible to monitoring
[0].

v2:

- Rebase onto the liveupdate tree's next, where kexec_handover.c is now
  kho_core.c
- Say that kho_init() bypasses bootmem initialisation on a KHO boot
  (Mike)
- Add a comment on why pageblocks in CMA areas are skipped (Mike)
- Add before and after tables from a KHO kexec to both patches (Mike)

v1: https://lore.kernel.org/r/cover.1795928397.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/2vxz4id3wgu7.fsf@kernel.org

Chris Down (2):
  kho: count bootmem in zoneinfo's cma after a KHO kexec
  kho: count bootmem in CmaTotal

 kernel/liveupdate/kho_core.c | 39 ++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)


base-commit: 0f80f5e2823eed06bd38315ca5077701e739017a
-- 
2.56.1


