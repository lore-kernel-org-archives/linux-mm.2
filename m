Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53F84606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:43:15 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 560A76B00EF; Sat, 12 Dec 2026 03:43:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 511F96B05B1; Sat, 12 Dec 2026 03:43:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44EF66B05B8; Sat, 12 Dec 2026 03:43:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 16DEC6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:43:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 638C61A04AD
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:43:13 +0000 (UTC)
X-FDA: 85534691466.16.FC5F27B
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf30.hostedemail.com (Postfix) with ESMTP id AB9BF80002
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:43:08 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064991;
	b=7DpXbNwJ9PNZ4Kq2AGuLEFU28Gs9cKYMSGp3kMSH8YEleB2vhkCpjGZdnGLf9WwTxeQXVq
	RIeoi3VYQmBseYrc0Q7+X2nm6IGzXnyvIXPxgK76FQ1gxSbL2oWzFUXNjxYsRGs1IS3leG
	hPIj1E9TevV5vihpxel3y96o+KJP310=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064991;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KvrLImb6iVGQ35tyuEi5qX+sM9fPhIJQR9lIA6bLgL4=;
	b=uno+3KT7LXO3yykjEsYyA5Gyk3Aa0+YnNvZvC1/xTkBYHtFp4clHiNRZ7ldNR9XCWtePh0
	kALNDXzXEWReWUzbs3DYuaOOnUE7Nz1EB1OmBSkc1qsxPnlzXI+shLX9PKfe/ZK1S8etEb
	uM/gKOXH3T2qx5zIPjQnjC0tJiBsMRw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 08b340b2f60811f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_7B, HR_CTT_TXT
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_LANG
	HR_MAILER_MTBG, HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER
	HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS
	HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NAME, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a5cf8fe7-828d-4cbb-afa5-711bdd57def7,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:a5cf8fe7-828d-4cbb-afa5-711bdd57def7,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:fca683372d577228934e61451525537c,BulkI
	D:261211214339KHTSX9SK,BulkQuantity:3,SF:17|19|38|66|78|81|82|83|102|127|1
	53|865|898|1209,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:n
	il,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 08b340b2f60811f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1206918624; Sat, 12 Dec 2026 16:42:59 +0800
Message-ID: <e9769c1c-a05c-459f-923e-f3e8f78748e0@kylinos.cn>
Date: Sat, 12 Dec 2026 16:42:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/damon/core: add kernel-doc for
 damon_set_target_pid()
To: SJ Park <sj@kernel.org>, Enze Li <lienze@kylinos.cn>
Cc: akpm@linux-foundation.org, jm5905938@gmail.com, damon@lists.linux.dev,
 linux-mm@kvack.org
References: <20261211161045.95446-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261211161045.95446-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ur7ezayhfnmtorn6o8f1cei93stfgxna
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: AB9BF80002
X-HE-Tag: 1797064988-416723
X-HE-Meta: U2FsdGVkX18eRJT+HTABhR1BmLkvzaHxosybLBpIXiAhunJ7imHlUjUugd6ZOTa2piVO6A2kFPNIoBV6KwpY2pB3DXJtpdNeWnX8wpXhALr9dyToJqQQp4JtwPq+sJNIUdcv8uAvcQaY1FgVa1V5QbWq9d09tj3S84PZWKb1m8M0ZJzlzL2usqBZCZSpQJ8w+jCRr5UEl3/w13j+347HEtpm0wC323lEAPJ0K4uoCxzn+CapdWzKU/yE3qdFlyiSKzT+P0LBix+sGQDWXuT3vPyO6aEkEn9GlVhe0xtDRmM3c5Fkw1O1gpomQ8Aa7B5yfnQwPUVDx+/mwwTS4lRpD0bmq3xzx3KqBLrxx2uDBKt56GoLTV8tjxjFBoTHG/qMUdqVK1Wcq86VN2EUx7MYnCn0l/P+0w5QqNzVY8UbARJbmwVz5/EuAGQW5EmOZ88OImVdgrUi6ZEHmc/mjExFIgpRKxyK3TmcyAjWUE7t/ieNIE8Xikfaqpj/fP46c1xL7R8SivtiVgYsQJOM1u4tqUpfc/ZRwiYUePePnVTxE91qUijMiIi0UiHC4XetfE3U7n4gQJfbSAV2Yd19tSmbS349qkGzB9h0ME5SiXA9zzFNkZUDoUT1lnBdIZtLpuWwlHtAKu2KqnOwqWQT3+LNxDJeJGXXSBNLCDDyQTjN8XMgQXSl9rcl4ITtAHGDc2vXguc0Ej3BQ6/uagzPIDKsap8Vb2yx26oOPEFJv0PqpR0mqeqvaQcSBYXXFoYLQpSWttpU03bBrzTeS/vwIp4S1cNthWm+wZN28EQ1eDhJTpeqWFTsZhr3fST3zKe/VJzRsgg+WopE6u3gU62GJNuosnzjQl4sTiQOxh687NyU1hckM5r0XkkiPxR2WK4QIucH2UTydgU1O05CHGe3SUB3VdmgXu8kjVTnnVMo5xyA+xCOoE1niCTxTi0rFrXh7wBerz+dT2ZwlLo4RJEBSyF
 NX2HiSab
 tDVx175n55yfPlX9yKxuyJ9dpMbvu4C/DsdCPdZzX11/UnOjnUSQf4jouai8ZjT87yWuHp0rs3oLffps6VX3mpqUfjEUpndwt7ELu8oJjUQXskCRQQuwAVYGXo56xBwKSS+8CMhXgFFrPrATEgCTIlGf6NFUV12K2uenw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Fri, Dec 11 2026 at 8:10:44 AM -0800, SJ Park wrote:
> On Fri, 11 Dec 2026 21:37:50 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> I think you posted this too early.  Please give time to people for adding any
> comments after you shared your next version posting plan, from the next time.

Thanks for the review and the note on timing.  I'll keep that in mind.

Thanks,
Enze

