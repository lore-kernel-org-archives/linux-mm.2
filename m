Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDB67606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:00:34 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id A07C16B00EF; Tue, 15 Dec 2026 01:00:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B9B76B05B1; Tue, 15 Dec 2026 01:00:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CDE66B05B2; Tue, 15 Dec 2026 01:00:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 077D46B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:00:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0A758A8EB5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:00:32 +0000 (UTC)
X-FDA: 85545167904.24.9FDAD28
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf27.hostedemail.com (Postfix) with ESMTP id A4FDE40011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:00:28 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797314430;
	b=DMLF22m19G1J4jEfBgpRy4bxad/UvIgYOAy0E1xKqOcaHzt3KX60s9Wo3mQBL0aahU6qaU
	jh0AjZHGjxLiS/wNt//t3d6yMl1wmewYooaf3EpNb7M0d8jenRJDbwyf+VHc12BIJ5u9Qz
	3zSY6Ol2UPcWpFPMzSMPA/j5ucP+EU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797314430;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5srQXPpLC7OFyxjg7sBGE/fNb/ygfa+WSKb8E+V2t0k=;
	b=UlFN1B0nMKKouLPFq+eqM5lqEnIHhxfnJXATvCtG832xeUMMuYeS2LgTfJJeRwfxKvR686
	tcQlK46kh8beDph7ajsj8lZAs+tg1MW9k97g/taSjPxBxkef+e+pBE4CS+JSMuSkofC/c3
	E6Z/Iv2B/WC22IqlarGAUckRlZEubdw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn;
	dmarc=none
X-UUID: cea28a3af84c11f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0ab14a20-e4a4-4db2-9044-a192281ab319,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:0ab14a20-e4a4-4db2-9044-a192281ab319,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:3f6184a4de48b9ee1ced9e372eb5b641,BulkI
	D:261214162157I1KUAZH2,BulkQuantity:3,SF:17|19|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,Fi
	le:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cea28a3af84c11f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1580475538; Tue, 15 Dec 2026 14:00:19 +0800
Message-ID: <cefeb412-c814-453c-946f-2b0674f74168@kylinos.cn>
Date: Tue, 15 Dec 2026 13:59:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org
References: <20261214152522.97165-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261214152522.97165-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Stat-Signature: cxym8kupbje9xdt6bsdj4xtjoh8kh779
X-Rspamd-Queue-Id: A4FDE40011
X-HE-Tag: 1797314428-893424
X-HE-Meta: U2FsdGVkX18FD4nIzi7Ph73k9FaBpOxoJkD46xy14XiybQ/oz9D2EnEyn2fdmYB3FtnW7+r+bzbxzXbRR/hj91X87eJf/G6Zu+6I5cMPYA8mFCp9yWtvlZ8Ns3ltX53WiQwCJAv/xqLc1hJXs3tsA0g2IwCd9yeOYyr58OEg0l1/KK07iXYsMx1IPiqUStCBQyjREj3BLeNN7pLrk/xap7SC2fTEdNLDPT+sq8FPA+3pYSzDXlFehj4uo7yv58jouD7apGK+RwowuOvdoxaALKYjjVU5vmHhkAvwtkezZlGmlXN4K5rbRNwcENXcCDgPJpy0OFV6ZEUjWeVZ/YZkO5/3xIbf/GqhTUcF4ksrxSBfA+/Dmof/vNeQVzRQWl6To8Fnn/gC2NZaq0mcsdaYQyH+Avo9gABcvS0ZxS/Dv0ddGWwu3UkqpF1QXb+PYrALiEEmhMWNzNRaNSkkg3X0YANRcXTakDQQByphe0HN7NtliUF3zmWqDJ7miUEHx77z64s5B+5JpsGprnAp5xP5p0QClaj+JyOYMuAfD+TN65c0VB4sGGa4fHs17oQgskBvBX7QdWBXM7hKyZa4GV4+kc8d3MdF/CmnwZI9EHGNHXJGY1xlunkMM29EyCXREjLiFjFyEPP/IqCmVU5pUpASz+X5dEACyqlwdqpb+BV0U9HssbdChUsIIk/FJIIFOS+uvGH1UkEN4eWQsN6SW5ax/49rJ0ATxz1NRUCwbv07sdcpNHY4ScN3A/b37JaRPGN+fSFWJ/+C0fdxGkocb5+vA7IHAy0Gxspl8wCfxiiuB0O+PvJEmAo6Lj6Ok5H+Xa5iQBYj1ARQnRAE60lLmvw1z5aBKpiNy/2/Ai00rjFI0zrhLEGMW0sjyjKXAMehklDYIkJ51fWKhSN/LKaCmTD6DJ0Wbrh4pEqYz6ooHLaaFdQW0OPxmJBfBQoVkf7GofeEJXyXUXZPljTTYB11k7D
 GSyohTYg
 S1/9zqJ2JAb5vLQFDjoalJOvBis+sy8qd2B1Yi5vhubQzBJNKp7/7Mn0nzFpXBfNPcw/hwaxoqC+MyHh+mbIg2v0Zrwu9CvbRxD3UiRaVqmHQ+uk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ,

On Mon, Dec 14 2026 at 7:25:21 AM -0800, SJ Park wrote:
> On Mon, 14 Dec 2026 16:15:29 +0800 Enze Li <lienze@kylinos.cn> wrote:
[...]
> 
> As I also commented on v2, please share the revision plan first and wait for
> additional comments before posting a new version, from the next time.
> 
[...]

Noted.  From next time, I'll reply to all comments and share my revision
plan in the previous thread, and give others, say, a day or two to add
comments before posting a new version.

Thanks,
Enze

