Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7E44606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:45:20 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D6CBE6B05B3; Mon, 30 Nov 2026 21:45:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF5136B05B4; Mon, 30 Nov 2026 21:45:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBD0C6B05B5; Mon, 30 Nov 2026 21:45:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D56A6B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:45:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EB59880243
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:45:18 +0000 (UTC)
X-FDA: 85493872716.17.214D901
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf20.hostedemail.com (Postfix) with ESMTP id 8B1E01C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:45:13 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796093116;
	b=WsY1x02pvOart7a3WFxzr95fOVeEttOrBuylbUtQz0WzC3rwKWgdAtO7pJOxUlXG+L9t6g
	9CxsPi//XM/lQ47wEwFzgATUQLmGMc2oHYYlO/nMchMoHaRdFITJIs2DkYRi0XijoYfXrb
	zJOl60sE01RyIB33qwIzYcQ1PpWBw2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796093116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xUyVjichzDYZlH0uJe/6cENPCjnwtjvwoJ2O7+iksBY=;
	b=HgNhxylVsZ21Zp+k8U/r79Ta/qSXoSmh1PkpA5XVuzVFh2Z7QHASKFwbeB/8ZEGCpsawxZ
	BJAHxoIv9BMl9GP7+hXuMJacl6BYUop9e7Z2K7zGpy9O2gZYO7b6yK5BUp7xfTvXVirf0x
	EVBa5pHQKlNV6xKMJ45Oxnnizm0y3Sw=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 36c5bd52ed3111f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:cc42b5a0-8ae0-4938-9c17-85b5cb112a4c,IP:10,
	URL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:cc42b5a0-8ae0-4938-9c17-85b5cb112a4c,IP:10,UR
	L:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:3ddafc9f7b7c66e3822ea58e0b731e9e,BulkI
	D:2611301735206A8U937O,BulkQuantity:1,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:11|82|1,Fi
	le:nil,RT:nil,Bulk:41,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 36c5bd52ed3111f19a56ed5b684f684d-20261201
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1724735839; Tue, 01 Dec 2026 10:45:05 +0800
Message-ID: <3bed1780-7351-40f8-83c0-d95f4341715d@kylinos.cn>
Date: Tue, 1 Dec 2026 10:44:38 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] mm/damon/vaddr: advance migration attempt in folio
 level for filter out
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261129191416.92575-1-sj@kernel.org>
 <20261129191416.92575-2-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261129191416.92575-2-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: i8p7gt6gs77dhbyrandr73w4s46iqhc4
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8B1E01C0008
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796093113-480950
X-HE-Meta: U2FsdGVkX1/LxkHNjdJSiF4Osq7pStszYQz5PSYrw3N9sHyE2cDbFtKf1d6xhN4qqU6EYa2zJfKaUdd3ddLJTM7w/K09b103fdg15wrJ0QnXt6gDEucAy2jmt5w9RAMxnckAZEthGi5BLYgdRovHn7I/b+7Yf1BSzwQAAP6S99J+5IN0Xqe7k7F1Jd0ERyaMwqeCEEBEdoA3QtOtK4D3tSCpU5HNVkff3nKRZM9gjql6MlpzaFEJdCFT1sr7wO4Rj43ZZHByPBleJ5FuCqRHNukkGX+QJh9ss9kxG5O2IwGpP3pXq6JYyYnVtX0VzgmBz1xUdLdL4m+WSKj9Mp9sQBuLMwaoa/zrTjrhi2ZKHSPsKXGOrrsYrlYkr5tQEB6ZCN6N/I89DIrdvOoQtI3VLM+vtCOA19kNeCCkG1VRZgP8Pm9gtGHmDEQaTX/A81F5iCakVCcHNKDCGmeXPbwG311HEiz8gk4biJWQsNGehU/cOR0ixd6p5pxlZpwA8VofNw9EV+TKezOuZSsc3dxM83A0LlvE/CTtf5uxmjB4JF+7GiCs4OuvM0fjojaWk+FTJZdRB7m+YXUXiwZsQ2Zmy0HdWMN+whfWeBO1eI9px5s203yXnUk+vrhI7Km2qx1Cef++qbJTc3T0EMJ2HoeWtjwEdi0g5apNlZNqjheNDS0VfgHbBCYHVvy68TKwpWtjNm2E8VbB7JIqGWRuFljl/a/P1EbVmDjB7+bHwRQ1pAaecnwowqHsfRybZD8gV64t6et2+8Q4aEBwSCAhQCZQzwrTTyG6JGdOUiVPl3fISYBxzNIMLDaMdNC7JC63KIfzDYp7mqCDuu4yzJniihw3By/BfsfhYgPapzpmGk/TrGt/4qPiTZ9TVwG+ksFTyKw7D+PzpH2d1dSdpn3dvc8vFz64juef5IctT/uut3ky5AekkxufcpvG+8LfjUgPgL9gCs+jkGU59xE3Q4kuR98
 y4L4AnJG
 wZNq20XYf1r/6j1SN4zd6D7yUaKkPz81eE5/AiPBK9coCx2nXLF0rhwJtoZNO94uAKvvZ1nVg9if4s8M3oZ+rWAM7qCvM2IdXvvSS1cXMnwh0eApN6g5zexZOX1LnwS4uL9P70RtR0WppdBJ9m57bWWnDyo8v31CSCkuhBKytQ4xjAqXO+4dpyDr3ZNu3yuBQJOC2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 03:14, SJ Park wrote:
> damos_va_migrate_pmd_entry() finds folios to migrate under the given
> pmd, using a loop for the pmd address range.  The loop advances in page
> size if a given folio is excluded by DAMOS ops filters.  DAMOS ops
> filters work in folio granularity.  Hence it is more efficient and makes
> sense to advance in the folio size.
> 
> Advance the loop in folio size for the ops filter out decision.  For
> that, do the folio size based loop advancement offset update before
> applying DAMOS ops filters.
> 
> Closes: https://sashiko.dev/#/bug/linux-67c34df7-6dfb-4e18-9ce0-0d26915e5785
> Signed-off-by: SJ Park <sj@kernel.org>

Nice patch.  LGTM, thank you!

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

