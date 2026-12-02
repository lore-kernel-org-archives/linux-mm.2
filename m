Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23545606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:12:22 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3E7CE6B061E; Wed,  2 Dec 2026 04:12:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B8416B0620; Wed,  2 Dec 2026 04:12:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A7616B0631; Wed,  2 Dec 2026 04:12:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 078066B061E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:12:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9FA2E1A0220
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:12:19 +0000 (UTC)
X-FDA: 85498476798.10.32460AD
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf25.hostedemail.com (Postfix) with ESMTP id BAE60A0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:12:14 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=none;
	spf=pass (imf25.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202737;
	b=pccjGMbGHlU2xVKc+FSb6WWHiYnQMNCnE/zyOKbIB0/lDF8ktSNsZ9C6JQdW5OPjUQiPyy
	VUYZZW0j304ADnHgq3y1stWe3/DO6BGt63AC+OHYr/8zlXMYoQEp1VX1xQ0ht40VCbOfFU
	gdipNaLb40jvEZc/HqaORuVSkSV+UVw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kHpiD6qYJ2QS3K3eAVFbXtuIGh8OVzUGPUxo3ukPQfc=;
	b=lO/biCUPnPxEhVVVk5OULrkv9WWcla/YoVMvvhOr0fdfrcyEWigihz62R8W3wfwaX/3Yef
	3PWOkVzHPrK4FLSlpXd5bDr0NNBExyL0ynJIr4XXIwhwLAYz/H44UgBP4Enku/jkCWKGmx
	u8UtnTWnaFU5mG4HY9wNxvpBGt0+xfs=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=none;
	spf=pass (imf25.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: 6f27a3aeee3011f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:960ad006-654e-4c8a-bb6c-0211804285b4,IP:10,
	URL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:960ad006-654e-4c8a-bb6c-0211804285b4,IP:10,UR
	L:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:d9899abf7fac105b50c951c20137b95b,BulkI
	D:261202171206YPWWFIXA,BulkQuantity:0,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:11|95|82|1
	,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:
	NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULN,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6f27a3aeee3011f19a56ed5b684f684d-20261202
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1083385828; Wed, 02 Dec 2026 17:12:01 +0800
Message-ID: <b3c2c706-03fc-4f10-9a71-4afb213d0901@kylinos.cn>
Date: Wed, 2 Dec 2026 17:11:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] mm/damon/vaddr: implement sz_filter_passed for
 migrate_{hot,cold} action
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-4-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-4-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BAE60A0011
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jwd1t1yezrbzadr6eg9b3xjjp4gmj5cc
X-HE-Tag: 1796202734-573363
X-HE-Meta: U2FsdGVkX19sZzgZsARH7iRhhdzQ4Ov7ambHOm0mV6h4Mbl/zvag5EAeYofkzgWUfDg2psjM78NmcGYyKPU+I1PeGR/o07VQLVNPIDUyY7rE5vk+Y0ssBojK5CiskMBiGkBSfxB66kwBS/8aD+DUCgBQXdUUgQXwpypm4hRMzS15Add0JFEK31HZkkKElf0aMYaUMbd0lhP7TVDyJ46HN4t6tRolYCzmn7s2v1n7Sa+qBBe7h+derqqoQVI/3gm9M2fLETivrgcWhdx4uNJ2sWojCP1kQBudaOYWiPOlskOlaLz9TRevEWVVLZcYiqgrtlxWEprbDNARftz1PQtcPubuUG/HRqkg/66oc/tyPWwuy6z48gcaVEcvhMTAZhYUS4GmZno/1STFcQO19aswJ/WMmHPcjdyWoH36lrLL/Ed7YF2s5bjcriRnxrQ//NYj7ZV4yRNYP1B0yM1bBmmDKF5Z0QzmACcU36WNpS16TnNybiLVY679piZ2SmqFmfGA9mZucZtY0AuzEd1J8RNMOsIUY6pat4h8gpCq0m3LzgevDILIcs7mNZgRLUYAt+iA0tWrcLtesmk/axAqECxH+jz9vrHc+PTSrbDu3puXFyNFZklX96P/KGdRtv+G2Z61uaQhd0o/fjQ8U05WfgCAWMSwK9HuXGRi8g2z0n/fy5wZK4lWO/MtO+fRcx5iz0UkIS87U+duKEnvzVHCbSdbI6AXjbKoJ5E4WqwbEybmO86qGax/4w+X+z0JGo3MKwOp/FACChXjLitvAwNJr5tI8MDCrjp7lS7R0/3IceXzHs4iypoYzIvxkQ/fXEehi0Dvr8hLINAn/UQFKTKsiY2H4f7VwIx1bt5zPc+9GhnAkmjd3HtDOQvKMgvC0o9VTLJTbOko2aYSFFJ6RVE18kN0njv7GQw10NIIRrez8pWXUR49XPNbCxyGJr9zIOBiCHJj9bk+YEwJUOjbj4xyNrT
 m+7tVufL
 QQSTmGEEUNeiKvdRMyjpviesTPveRtET00TVKFWhB2odWrpBHXDBQRgk0M1JJ4C5ETh/TZnuE87L63pHvI5YBatbm8PnJJdstIUK/0rrBFoT5PpxWk1Ws2mVYeNAPi4MXbVOdulgKkHJMaPFnU9bc+G8KELWr+zWaLghB8BGfwM6Sbg3nzF0USaWA0blQvODxtSqsmpxWocFi9ZcSDUCb8Dg7UdoOBRaLeT45Kzblnq4q5No=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On 11/30/26 03:14, SJ Park wrote:
> Support of DAMOS ops filter and sz_filter_passed support is up to each
> operation set.  DAMON_VADDR supports both for only damos_stat action.
> It intentionally does not support those for madvise-based actions
> because applying filters could make it unnecessarily complicated and
> expensive.  The vaddr implementation of migrate_{hot,cold} action does
> support DAMOS ops filters but sz_filter_passed.  There is no real reason
> to not support sz_filter_passed.  Add the support.
> 
> Pass the sz_filter_passed pointer to the filter applying logic and
> accumulate the number.
> 
> Closes: https://sashiko.dev/#/bug/linux-986e8b64-8e65-4e32-970f-4d3ebdf8206e
> Signed-off-by: SJ Park <sj@kernel.org>

I tested this with a tiny test program that just allocates 512MB and
loops:

  # ./m512 &
  # damo start $(pidof m512) --damos_action migrate_cold 0 --damos_filter allow anon
  # damo report damon

Wihtout this patch:

            statistics
                tried 533 times (22.106 GiB)
                applied 0 times (0 B)
                0 B passed filters
                quota exceeded 0 times
                0 B
                tried 44 snapshots (max 0)

With this patch applied:

            statistics
                tried 4,304 times (178.858 GiB)
                applied 0 times (0 B)
                178.033 GiB passed filters
                quota exceeded 0 times
                178.033 GiB
                tried 356 snapshots (max 0)

Thanks for fixing this.  LGTM!

Tested-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

