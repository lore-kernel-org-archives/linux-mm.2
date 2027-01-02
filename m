Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D40E9606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 11:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii3OOd12
Received: by kanga.kvack.org (Postfix)
	id 0A3166B05B3; Sat,  2 Jan 2027 06:37:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 052C06B05B5; Sat,  2 Jan 2027 06:37:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E35C16B05B6; Sat,  2 Jan 2027 06:37:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 374136B05B3
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 06:37:06 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1B0A0160435
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:04 +0000 (UTC)
X-FDA: 85611334368.14.A2840DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id EFA2740006
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 11:37:00 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ii3OOd12;
	spf=pass (imf11.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798889821;
	b=IY3MH+zoJmW1DAwpgv/uKHU3mU0v/g40hC+C9Vy6UPu3UclbCQhAphnja9Z4epXSbFrbMY
	FlY0ft+UQbl0kBibr3GxMXo2IWlXfrtLtcp98rTKk2qf9xKDWlQLsobcPiV6nLLFJNv0C/
	CBx73q0DnSiMTpafD2dzo3EmiEtvIX8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798889821;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BJKrwRamcoy7xHrWsIQOkTittuneNip/VuFU0Za+b6M=;
	b=jWya28et8SpEpT+LbdSJay2JFpL3Wan5r2/l9KmEII6VLUXbnLkKZaZvEFgMXz3kqbp56n
	2FTHRynPFps+kABvYzFZif/epPayitDiVM3fB4Pgib8cziLvk7xRa61LKBGdL02VvXEp0g
	Y1uF+pVWqbn7qyEZ9Ns7w/ObaP1kOSo=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ii3OOd12;
	spf=pass (imf11.hostedemail.com: domain of devnull+topalemirfaruk1.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+topalemirfaruk1.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 84C9560F86;
	Sat,  2 Jan 2027 11:37:00 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798889820;
	b=mkUw6SishpiWsgoTibNCvfg0EK6IAZoTEI/7+/oCRc4u7pvtJyavO0zXtERIAA/wOxZv
	 fvgQfpbevH1XrTatrPog8gqRGnAWSWRSc1/xERvf9+/PpEL84iij6/pSsl1U59YyWCLT7
	 /iPPX4IgA7BfwBrpFRIJKFHk8t99u3x/GDg1f0+CiRgeJA4yYZDvNeJUilfX4ACDeD8VX
	 iY9jQRC0eEemCwxrf67s98ZwGult1QRHI21lN2g/444QBS8iyIT5I2h1A2tgGka8VWtjF
	 7VfmytiaRhuOhcMtd+0r8LH1ThoU6Altm85XlRnvsqZ+lFlOT6HkXNJgVhTm4jATVCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798889820;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BJKrwRamcoy7xHrWsIQOkTittuneNip/VuFU0Za+b6M=;
	b=h7wSuLKi5Hhra+NTSNglIPBj/7dk+aU9Qi3LInArAbBZwn/bEsaeVATjLcFO0UELmFue
	 LTOHQVjgkvSYi5Cx3/bmu/mQr/726KW2tL2IuBet6em/VqOaho5g9vJOMUU+CqzzXuMt9
	 p9aW/PN1/6LKhH5dMzISeQ4FYQvMX+wQ0hHRnHd2xG+mxMBjV3OKZN9P8ufhDwKZyRfYl
	 6X+2QSrdn87QjGCv9fj+SRnhC5a60HgYCFXR67I06pvRBQSo0zXKZwyFAVPmcRYBE2QNz
	 Mg63D/K6coSnbhjJDzGznrUbo5vGoZLlKLS+/6dTIF79fD/KewnLAfUUFAAtG5FkKcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 825B71F000D0;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889820;
	bh=BJKrwRamcoy7xHrWsIQOkTittuneNip/VuFU0Za+b6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ii3OOd12fsWjN7y6ihchGltXdjG2a1sB5mfOL1kCyrsz+OlwBh0csTJK2s+BFv0Ae
	 ms2cANYz4W7ta7Ki4G9FAGliU7nkNc9/aovE6RhXKXs52NsjmobtJESExK6YZ/KzeA
	 s6akub8az2e7IfMHeD8lQdtYNT79eCDKWWJaYeR0GmDS0VYrk4D+PktcvdOUKajgQE
	 4zdGZoadSPXqRuxF1j3OYZV4VoxcMv+tZ3L6qgSKGRDUlexGIfOtagtrVnVwyyry6u
	 3sZOXwgM36HnavmMnhZW1Gbqxn51fhH8LyGYs6SvzslWz0ToO4sWdOuetRUzIsNvzB
	 jQXaIErVPnAqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C35959556;
	Sat,  2 Jan 2027 11:36:59 +0000 (UTC)
From: Emir Faruk Topal via B4 Relay <devnull+topalemirfaruk1.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 14:36:59 +0300
Subject: [PATCH RESEND 3/4] tools/mm/page_owner_sort: avoid reading before
 the record in get_allocator()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-b4-page-owner-sort-fixes-v1-3-ba4f7c687623@gmail.com>
References: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
In-Reply-To: <20270102-b4-page-owner-sort-fixes-v1-0-ba4f7c687623@gmail.com>
To: vbabka@kernel.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
 david@kernel.org
Cc: surenb@google.com, mhocko@suse.com, brendan.jackman@linux.dev, 
 ziy@nvidia.com, liam@infradead.org, rppt@kernel.org, aquini@redhat.com, 
 audra@redhat.com, caoyixuan2019@email.szu.edu.cn, linux-mm@kvack.org, 
 Emir Faruk Topal <topalemirfaruk1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798889817; l=1874;
 i=topalemirfaruk1@gmail.com; s=20270102; h=from:subject:message-id;
 bh=nTfBLElBBxHSUr6c6hXMS52Ddhk5qNOrkV1PayvT2io=;
 b=KsiPkrnVkmbOQcd16lMirGM9YgMgqYsh7n1v5PVuC1/2DiAE34ReizYk1U/IofyIid+optxX8
 veYvd/tunNdC4HodTJ/4THLXBcsAD7FnuBqJBFw80+Vs2QMfTusVfpP
X-Developer-Key: i=topalemirfaruk1@gmail.com; a=ed25519;
 pk=sJyGqxY2+7IhwfepHMbk+wkQRiIqWUk3jbsPfB4XWlc=
X-Endpoint-Received: by B4 Relay for topalemirfaruk1@gmail.com/20270102
 with auth_id=2091
X-Original-From: Emir Faruk Topal <topalemirfaruk1@gmail.com>
Reply-To: topalemirfaruk1@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: EFA2740006
X-Stat-Signature: sm5tob4d3roj5toq6u1gwtt73krzy4mf
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798889820-813756
X-HE-Meta: U2FsdGVkX19PfUn3HGP6nk2jWoQe1mFTM2cs2/JyyFxG5BGhlKCmxWdyjzzl4rDYhvrr7lwp2410QMR+ZKgD7IO8rIG1p/cVocKioJADvI1C2st9Qwzn6I2D7PX6Jeu4MbMR1FGT7fybPkWr9Ogp8WpFC04LATESbX8AXjn3udOCgppUT6lrQZgFgivBz18VbKk57gWLNGRvP6Im5OsKLSlXblQivNNgwH/Tb9HB04kTjCVakh7PCXH2EZAraBkgf2Ipua4nkHNa6uKBpNYCBBET0z5H2bLU+cRuRhlJ50yw/DBDsdpcm1v2Ryn0yeTyj+PhXlw8amBHDhc+6rhFhInHlUfsV5zr4oUA0GELOZD/W4kY4eB+Tyr+NiPIZq5RgHOuj5bnuTFoSp08J3Tsa7OuwStsnPR5As3DOrKl6s7u8JFkCyNg8WuA7Psm5/UzJZOcLFe1Lf8XhB3PB8+WzgsFv5mJ+GRfhuIMgVoumrHXJln91RcK0cyd3KFBn6nRa33fGDz6DfNZBVSaEB2oBzce9CbHiUpC2/bJZ3AELtn8JlIzDK2OuMIxnqxHP+G9lvT2BS2X5YmnmYnlc8RGSQ26P7veI/QDw1to+YcIG0SxVoivxj0sOY2ccQpJnyqdMxTk5LTs9ZlSF+exO9FLlM3yBAgsRt8uGouiPDzh5oGw563VDAyw3Hv0RqrZXXuPreg18/Mh0hTiwxJ878uieCpxS/gg1RTaM4E3QIrb2P+ZEkxmeZAhV1TMKOfnnR4ghCn1eedymHt8q5gsuVT+pD222GH1xLFoiY+3HxDivCnUjEx9PeI7Zq60LIQPYuMp5v/VKcJqpJP+l2wio9hAYT6Tpw9wDRUWNfNYWf8mq38hQBiS+BzvanECuh/iyq5flfuHl5fxnD7mk1YOqL+6JCigotzZt5ufVGxYxN3OPHhUJHtcgaGyXdayeWpDRpC1xQGHsZW6Yx9e7rrXpGl
 ZeAh4a9V
 vxJl2no318hsuoS2POweyfPqvCevE0gq5OwFbbEtzTpWb05okpXXATRfaFiiI9EdxYqe54D2vsdEFfXmXupWOningTNH258y96wnnjyT1RJVpAHLuZLwckOIHp9Jh99lATn8pSEzB1bMbtmKfh19zGwuscf4Qhl2SY1AGSwliTxhzbVRv07vBm5BpBeVpCsJXtGzGuCLhVTfytroJjhgS8ppTBnpqk9UGIlOEWADd96cNF0Aia5qApRKJo1euYOuGinlImhAPlf6ANffviRNQmsPM87R4YmzcIDT9EjkzMrmHcJHyjmTmDSU5MXJmn+AcHX1JBWuyMeROQPJnKdH6zJ4MaPxNQXSKm+p+BzabTdOfDEKIZucQRMDxx5bXqgi64tmJsZeX2UUBpX7JT/foZGOTj2ULBXgCExcPgDDsWkXKcYSVI96UV1BTa8pLWDnaNE11UWHihzD/xI/6EIOKLXWm2KY7U4Ld7X3ypIuHqFmG8mz7Y39lHURy1aPk7roB/4eCH9jEb6jpa93xW43qHzei8WiBvhLVEm2KEuUu8zUe/40CoT5zkEJGXh+1yfcj212dzevolWT7d52e6NrtxT+pZi5Hxn/oxTvUxFlSckMlRs2O+X4NNGDBgTSNfgNEeau6AH2o8U/G6MpVGyBNpHwId7ctJAcLyumCswPLZ5Dg7tOdFEsn3pyNujqfhpZk9dub9/NUk7AuhPL7OscSnNTm01PwQ8IMc6dHaNiERin5rUKaxonJM4gc/Q7hwnHAkPM07DOdUWQlWrU9PXYSBKuXrsdQiMsIXSYl1x9EEBBsNZGUN6TQGhb2MjrYVOtS5fgAYN8zulDLdwQ+wGjZdDrzKYqPYDCZSzkJ5/sZHX9AnwnHMx3uuvdimZGYjK9spM4YSy+GTtsWrDn0l6oZsVtAcYgyI2lqsIPFZSc1PQ5JZrRRXv6PUM75rikg+3Vk6sWVABWDlOGsF3j9xT+cnq7nBgJJ
 mgyRCTOu
 nfRjlR5CCCd3o/JmHOImWpOohif9Is0YDQljeRg1ZpKo10rg2XwesYBzLCwpSoopuaEMt7VnbN2D//nlswuZ8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Emir Faruk Topal <topalemirfaruk1@gmail.com>

get_allocator() decides whether a record came from vmalloc by walking
backwards from "__vmalloc_node_range" to the start of the previous
stack line.  Both backward scans stop only when they see a newline, and
they do not stop at the beginning of the record.

If "__vmalloc_node_range" is on the first or second line of the record,
the scan walks before buf.  AddressSanitizer reports:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 1
      #0 in get_allocator tools/mm/page_owner_sort.c:501
      #1 in add_list tools/mm/page_owner_sort.c:608

  located 1 bytes before 131072-byte region

Stop both scans at buf.  If there is no earlier newline, treat the
start of the record as the start of the previous line.  Records that
have a preceding line keep the previous labelling.

Fixes: f09654bb8812 ("tools/vm/page_owner_sort.c: provide allocator labelling and update --cull and --sort options")
Signed-off-by: Emir Faruk Topal <topalemirfaruk1@gmail.com>
---
 tools/mm/page_owner_sort.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/mm/page_owner_sort.c b/tools/mm/page_owner_sort.c
index 81ec8192ca..a277c930ea 100644
--- a/tools/mm/page_owner_sort.c
+++ b/tools/mm/page_owner_sort.c
@@ -498,12 +498,16 @@ static int get_allocator(const char *buf, const char *migrate_info)
 	tmp = strstr(buf, "__vmalloc_node_range");
 	if (tmp) {
 		second_line = tmp;
-		while (*tmp != '\n')
+		while (tmp > buf && *tmp != '\n')
 			tmp--;
-		tmp--;
-		while (*tmp != '\n')
+		if (tmp > buf) {
 			tmp--;
-		first_line = ++tmp;
+			while (tmp > buf && *tmp != '\n')
+				tmp--;
+			if (*tmp == '\n')
+				tmp++;
+		}
+		first_line = tmp;
 		tmp = strstr(tmp, "alloc_pages");
 		if (tmp && first_line <= tmp && tmp < second_line)
 			allocator |= ALLOCATOR_VMALLOC;

-- 
2.47.3



