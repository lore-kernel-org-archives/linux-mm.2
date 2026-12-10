Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F064606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=tfQNTB/o
Received: by kanga.kvack.org (Postfix)
	id B190C6B0772; Thu, 10 Dec 2026 05:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA2C66B077A; Thu, 10 Dec 2026 05:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 969C96B077B; Thu, 10 Dec 2026 05:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 63B186B0772
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:17:16 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C7F27A06DB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:17:15 +0000 (UTC)
X-FDA: 85527670830.07.4F0FDE4
Received: from outbound.ci.icloud.com (ci-2002j-snip4-1.eps.apple.com [57.103.88.222])
	by imf10.hostedemail.com (Postfix) with ESMTP id DD9F1C000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:17:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=verdict.gg header.s=sig1 header.b="tfQNTB/o";
	spf=pass (imf10.hostedemail.com: domain of deliran@verdict.gg designates 57.103.88.222 as permitted sender) smtp.mailfrom=deliran@verdict.gg;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796897833;
	b=V/a16LbHL8FJgvE5u2g/a0q2WphdGPBw9n+39QrqmXYnVQdLSa5pxyxeY5d5zvY009fV1N
	3MhhPJqIJWKoCQU729tfCYn68iecQbFqZWSk5WRaG2RFf6+ngSJXg3XjzeQ5haVvVAJ1vl
	8BtCOR3GNbbFajl9mJIqsbDPiCBwqKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796897833;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FKEQ93B6Q/fVLvA6SaNS8kvTr5y8vKmttqJNv5L0kU0=;
	b=380B4J+B5aVn/dO8Q7h9m+MTQahY5cwhEH/IKEIHRdTbkOv/knvd49Goz/B6wDwJXLc7YU
	mFb5ymcvEQbki+sfuNAJ78VtCNW6Z6AJXpwgMErmSrYza2GxZDFnCt6GoqM78MvkDfhYbc
	uTdBiKBIG7zL9uv7BMrIoaZq9mlbomQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=verdict.gg header.s=sig1 header.b="tfQNTB/o";
	spf=pass (imf10.hostedemail.com: domain of deliran@verdict.gg designates 57.103.88.222 as permitted sender) smtp.mailfrom=deliran@verdict.gg;
	dmarc=none
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-1 (Postfix) with ESMTPS id 93E8A1809C80;
	Thu, 10 Dec 2026 10:17:09 +0000 (UTC)
X-ICL-RepId: 01a25f74-f219-769d-9508-a19014573489
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796897831; x=1828433831; bh=FKEQ93B6Q/fVLvA6SaNS8kvTr5y8vKmttqJNv5L0kU0=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=tfQNTB/oIV6N+Q+Z2QHKu+Y1zD9R3eymSaJTWDA4OT/zrL8RPyjt+gSTE0KOHdmOZoa+n3okcCPT7VrwtMAWG0LUaPtR7n46g9BVlLKERMOVIIf+3livOow0tHYTwwdy5g9dIzqtXj94iOkkEwZEhaZuKpP3/MVLnkogavgUNZt+yMwdbWWo/LaNeoHoV/WyxA4q37fYGbmeXW4qdh+jQGogsWfafD1OICmX5zpUVVGu9tYVrw+8kldqIEITXCIEV5XrdkDU/YhjqUunGrLpJGw9Q/JzxeswXGaDfy3gtBe20cN/3F5HP2b2mRvC0OJSzMXiEE/nBPCB8aBkInr3Cw==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-20-percent-1 (Postfix) with ESMTPSA id BA66E1800AF7;
	Thu, 10 Dec 2026 10:17:07 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: david@kernel.org
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	pedrodemargomes@gmail.com,
	xu.xin16@zte.com.cn
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
Date: Thu, 10 Dec 2026 13:17:04 +0300
Message-ID: <20261210101704.54507-1-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXwo74JK+Xspi3
 kmUUC0PqTUVkufGrzbrqyXIzFm11ZsJij4Jcbqu/sNwDmeEhQohCsapdOuBWU/x4bSUrf/TosX3
 BTda5wmK+wykGLlIg3NJSG0RO5q1erU=
X-Authority-Info-Out: v=2.4 cv=KcJHIgYD c=1 sm=1 tr=0 ts=6b1a7c25
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=RwuFXZ2R_MmAvR3-S1nW:22 a=NEo9hPIX8xuL9zIVVQEA:9
X-Proofpoint-GUID: lH3rTwNfRBXXHKt9398Ql6QdGHLh4yYw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX15BI0eKN+L8F
 prOHOFIRN2WSXrH7a2qWpHGWXMlQxk8UR7imO515/lSDu0i6JJdaSU/0GzFiPD+0e+/Xuo+wdER
 XDvHd9wIs8/rjbfPJ1gRf6/Ybw2I/Fj9usTgtY1Xg56Ct5NB/OKFLY9ZGdyFHOw4xqSlPjadJUZ
 3+nz8wUB5Vf/78B2+kvSGblL3fcmsBpCPHKGsmm40YfcIFnzYdNojL2jOQJIny0/qIFVEccEkxC
 VT3ba8kihKkZ13+snypIdknOvBtQnjiSBCrYSoM5kVtJYVwSNDC6SRsbTWyWWOINfWd7gKoHkAk
 pV+edq90ed6ckvnGCB9hb5L0jSVQpX/kQifokibvejJZk+xOXN65Q3LSSnyIEk=
X-Proofpoint-ORIG-GUID: lH3rTwNfRBXXHKt9398Ql6QdGHLh4yYw
X-JNJ: AAAAAAABDHH6In+aVU1d6sgWr95T8bvrwiB0aKa6k+zkJsMxeTk1HwrZjziIpCpI1o1NcY
 gP6a5xT3c1zkjz5nVmgn2pz4jPHerysV2FhmPad04jTlez11g2fx8xeHPh3HMQ1S3u57AI
 AWS36KEO0HCy1BWRo7QJpYI4/x+VnWBIgLMFacWsMOcPfsE4zYSD7bLDeyw/fe3z0AQ+Vo
 auSGi240hnfsm8lPiOxa3hVC/awmBRk1y/IbYlrsUe+n+mi0FOlQpRD9IQRobi4QZQAl8o
 6hfR8Okk2VqAkTWzZ50fWbq8wM3F/O0p9XPD6rq+v6x//y4pcpptzyMyPM/JTHbxw0VpGM
 TZuQexfsOHhGR2g7VvD2Pa9gPeElcwzIIDQ+HxVHN0VJKdob1f60AOkBlIxVlHoUdA+abP
 trchaqn6GeJNdLl8ETpstcjfEriBrY0bAv/aFyegUv7gJ2ZhSf9qtgXO5brutiXEItKI89
 Vw21Ck8c+WnuEISiYYl4H7GKxq/lO/vD+/jrm68/zv3yyBwEPaYSMOlsp+m22YrK3tGYnI
 aMFm0EVM6yFs0ony7f6ZiH9/A3yW5vGrpvwPHmwLS7s+p2/M9btEKSi82xkFP+MOByXoLo
 A13nKwXtMQhix1zViBQTjX590RFahy0558jcURxacwT9sCfXMvisuqL4jzKEiGPVUat8Mn
 SoDBF0A/8/D32tDNxj1rctsh83BERNVdbEJO/kv6HWA3Fn7lJQZ9wBEzAFIp8DVPQaFtVG
 2PrbiLi0MnyxLzIkmA/gmagVdZ3fjTDqaoVW/EH2Kk/MuHcnvxTUXO3Y319vU/0Gt/ABLt
 Bk+1Crm1YxUIL+SK7OrFMHHH6HsQpYBTTppq+iPwu6FbW+XIC3W/JRDj8ExvvWpVnq5on7
 QU7waGxohaRWsoBMX6FB6yo4LfMAE1yRnLueNzufdmWzvqQ03+a6Ap/FJjaDO1n3IOiEoe
 u/wX7ekVKODSGJVpv8JxbEwQzEMsZ7aJ7kY3T9qGGcKugj+S66XsPbtSNv9KWXgKbBGtk2
 8lWjvmtKYNUcA8Qjm5A6zipVfKOBUFFeBTsJjS0xM5xRmDE+chV/0Zc2Lk5TSfWug8tMx4
 BKj2fwH/3LuhOcEkNAXA/ZbQU1JrtIdug7QYPWOZZPjkFffnSSAMJJ0UeQuuirfQrDawFB
 ISkkgrqpxhlveiiN0fuhCtWtyTf4dzbUw7Ixs01DJcE7H4moN5R9UwI09Qz4q8hTVWhyFA
 LVM2zvCzJoZ+lXDvcElWHlxhvORD77kCKjqwtlub4Sqh1vsj
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DD9F1C000C
X-Stat-Signature: nq5yu4rfm1c1pq5o5zowsc5fm1kuy69g
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796897832-85310
X-HE-Meta: U2FsdGVkX1/7jz/uNAfZ1evVBapUd7Ul+gKVVp3wPEAiVaihuXBbzuEF5IGowdPD7n4DHaKJsQcfZzheuJkQzAmaT+mchMTfpUMyOG3GpeW1cZzs8GNUUnFBShrukCxkM04TpGlxbuhDfkcedZmWCAYHE8hHeFU3/d4wHKQr6BIw/TVRzJRp31JKZu701xE7D2LZOxLrpi8B3+CEi4XUD/awG5SvrxXt0y3eOGvD6q6ilS+8T/CnkLM3D7af0iUJM2pQl/MA68bam6WsPUptDtrq5RSP6CeUFdhl9EM4Z4yEZrra6KJlETGSwbooVNUDPfTc1Fsug52ebykNrxCNGB0xuCIXDMRxfXUQYPrB/GdgQaCNG4Q0qMrlkJ6gHI0wsZqwUmYZ8qDaX6MZ+XUjO80Bum/8CNDAbQxH8Z9UjJXNbCX/ULMRGJmW6G6p4ydRbnN0Qrdd2h9CBjgt3XmU9JG2zaBh/uNRTyCZh2cCNZoh0ct9pSH9Yno0P0ae/r+J0TqZqIEZPKBDpG3CK37X2cOIeyB5imf/PI7rgyZtBWcahR9EQdkZ0Ml12FE+uAzsyEEof7uRY60m92R5k4DinUlYdZlzSxXeq23ns7WkO3S0+hjDE2skeH/zOojeaKC+LxlWUNLsY92Xs+nrw0l16MJvupb6dhcZXEyuKAgtBqjho0GRc06OLMBN3yWn/4GGzroGpaROYW8OL7rfn9i/K6/sOV7A8zT4w8188xBIK1CG05tk9b3F7GtXeDoYFxbIS1EUEy7Lri8nTd8zsIdjyx81lRSmc/ULCSWLpmENfg5x5nQ2lhd/gGIAli1yNWJlimF+uBRzvz3MtM00fEu3qwWxx96eZ1IaVTTUo+Bo+ho6xmO/h9jzL2U/hR2Cn9HHW5yv4M2lV6ik2GHixTK+6efRtbF0XmeSQls032zBB0MeiMVkj/rtEGj8uNAYvWUm50CzGp51a9fRsHjUf+Z
 uqMki4nd
 t+FIISg0Tf0lX/iqT8axokisH3dDwIGssEjBPws6if5zocQ1/MPEJymT6J/eiwVLxtF4y9UHtHXGvQ4pvFeGCYIcsMJAkLArCHtP6TLzOloinXlTdb+mNjkdPU3XazQ+h8lHpVqrOz+0nbc9EQUOJOFlgsgYETEVsNfua7JNQ3nLS2xp6i3JUe7SV0vqEFPU+bR+6q8cnYWPsNrrXYGYVWXFRpbESMjRObRmfPg6k91Nn1AlE8c+n6xpmoYJrtDp4Q1sf8sQBPvihj90zOx8OGClSMe0VwcPTbDZhg55jp5MBa1jAQCXvZmumJ4Fi+fGL5VC/n4qDMbjHRz8zqStStRdKSYLpg/q0pR4xiINYFcI2FQLQEt+gQvtv1fOZ5YxxKXUjN8hM5MofLZLvMl93eGAPBMKW1ZXCRsGZKsw/WRe9y/4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pedro, David,

David asked whether the lookup cost matters with realistic scan settings.
I'm not really sure how representative my setup is, but here are my
results.

I tested Pedro's RFC as posted on our 6.18.66 kernel. For the static
test I kept 64 MiB of distinct 4 KiB pages unchanged in an x86-64 QEMU
guest under TCG. I measured ksmd CPU time over four full scans after
warm-up and took the median of three paired runs. Then I added two
copies of the data to check deduplication.

Config:
    pages_to_scan=512
    sleep_millisecs=1
    smart_scan=0
    advisor_mode=none

Test results:
    Metric                             Baseline  With RFC
    ksmd CPU seconds per million pages     11.69      5.07
    pages_sharing after adding copies     32768     32768

I also tested on a hypervisor running real VMs with dynamic
workloads. On each kernel I measured ksmd CPU time and the increase in
pages_scanned over 15 minutes after warm-up. The VM mix and memory
demand varied between the two windows.

Config:
    pages_to_scan=20000
    sleep_millisecs=300
    smart_scan=1
    advisor_mode=none

Test results:
    Metric                             Baseline  With RFC
    ksmd CPU seconds per million pages     1.599     0.825

Pedro, are you planning a v2? Would separate measurements for the
stable and unstable trees help with review, to see how much each
contributes on a VM host?

Thanks,
Vladimir

