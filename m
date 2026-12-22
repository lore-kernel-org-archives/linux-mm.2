Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E6C7606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 09:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JrDoZWf4
Received: by kanga.kvack.org (Postfix)
	id 3637F6B05B0; Tue, 22 Dec 2026 04:07:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33BD66B05B1; Tue, 22 Dec 2026 04:07:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2521F6B05B2; Tue, 22 Dec 2026 04:07:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B6C976B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:07:25 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 262D68163E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:07:25 +0000 (UTC)
X-FDA: 85571040450.26.08E4B51
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	by imf29.hostedemail.com (Postfix) with ESMTP id C56DB12000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:07:22 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=JrDoZWf4;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf29.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797930442;
	b=3fpIi63Q2Pi8M27R5qiiPU/V13u5L7PKXO6OJfrNgrRrlia6tKQVKD3r8ygVoivNc5cW8u
	l2+IY2IvPteg54tMnZY67iuOCWi5a8yFErQI+vDGvNdoXoiW/4GlVihBJEzW1goaTrNvDA
	hjdQRLvF1Gwz5yuApKyf7A9qdWiURSw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797930442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0cF7nBXRPh6/fJfpFq605zCjRe7wwye9dhMEFWwtZX0=;
	b=dy4lx4aYOd71+jPUDr7xfxra7tGFhrdrIKQzgu+yDtBPqUeuphNxWR2R2iTyoBGrYOYJdf
	YCgp/hKDkMMkQy0N5wb0J5wAvUjXiWpF98aKRm66gcuKG4MNMH22PGKiiJueCZpLn+o7u8
	VCRssMR/xa8Y8s4RTls2AucSO/Kf3CQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=JrDoZWf4;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf29.hostedemail.com: domain of agordeev@linux.ibm.com designates 148.163.158.5 as permitted sender) smtp.mailfrom=agordeev@linux.ibm.com
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5USpb2455837;
	Tue, 22 Dec 2026 09:06:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=0cF7nBXRPh6/fJfpFq605zCjRe7wwy
	e9dhMEFWwtZX0=; b=JrDoZWf4SCTwjB49wVjUcF8suQ9Z+DEO0cSsb4fdNKKAO7
	AZJETEzVK6afScI3aworupu0GCYDZ7/m/eufw88+otHwgryhX1dyIpcpSqaMrQ6F
	5UeSOHQHpcsIfIVdCoA5pExaEISqo9wxV/lnfZDNUYjESsI6kfa2PEZdEmQtA2eZ
	RswrCBsctALpo8Gua4Jc1HoLOzMJNFRGuCFlUpDbjs61j55CqiftUT6LjInmeC6N
	6jkQpTAYBNHxkR9hAy4x2ncOJuVlPzCXq+cPuoZhwCVadIqr4l741PiZjZ7IQIcR
	CQOmv/eEBM7rWoL0gxd2ieK8w1GCWSQx+uSrMyVg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sftauh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 09:06:55 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5YbkE3387176;
	Tue, 22 Dec 2026 09:06:54 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffyx81-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 09:06:54 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM96qZo13894386
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 09:06:53 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B01D258056;
	Tue, 22 Dec 2026 09:06:52 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CC0A358052;
	Tue, 22 Dec 2026 09:06:43 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.76.98])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue, 22 Dec 2026 09:06:43 +0000 (GMT)
Date: Tue, 22 Dec 2026 10:06:41 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>,
        "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Vasily Gorbik <gor@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
        Marc Zyngier <maz@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Steven Price <steven.price@arm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Will Deacon <will@kernel.org>, "T.J. Mercier" <tjmercier@google.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Kiryl Shutsemau <kas@kernel.org>,
        Rick Edgecombe <rick.p.edgecombe@intel.com>,
        Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, x86@kernel.org,
        dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
        linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-media@vger.kernel.org, linux-mm@kvack.org,
        kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
Message-ID: <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-5-aneesh.kumar@kernel.org>
 <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: wkny5N8tOdsEeIHxKLFgF2dBjGOGfFLm
X-Proofpoint-GUID: FrUMNmnZXKMRvzAKCRnXsdNe-hNWYpIq
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2a3db0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=iq7nLckLTIyT54csU8wA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX9xx7rfDBvP/i
 iBff6gNlSUyyyRdC9RMAx1R819sundMevLbWUAP3+5zuYbdUHDlaRjZ31eTFIY8FZYbKrootAM+
 yLNM97dC5xjdE5Fk/riZlLG9OiB9vXI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX5YUQ7iwW0lRm
 tIS1TbccIDx4EDGMjPQI2KUcY1aKIgJHsBUVPk/WT6a2Zt7LszFcxl1u0a0vDfQomt+9/TjMcnU
 ScFKF388hYdisDFznN+AEfUHg8wNxOjjKvYLyTmjQR8vBVwJc78PvpHHl88+D7hk1HioKxdh6er
 SHAu7sRClxwLWJtLscfffBLwXMqaACbielMB9Qg1eLTKKSBwjfoarJlD9+tyVgrrKAcM3bMQEx1
 deNggYY9Kb86pItiuFLYjI7gyI6pPnv3zi68fFNkFevUtmJNt8yikwg4LF9uMuuUHmxpjGnAfve
 oIsigpBKHZB50of/WGSGczevJx9bZYa7bO2i70KoKSuWxwpAH5B2wKtTmP8P6P/8utIqqr/xEbp
 8+KbmFpcZD89WA13rba5fD6An8RmGpdVr90wzF0Ss1DYKrLwzSnT0a9ZZLKchyptdJQ2QNeX+LP
 veuf6DtXN5gj5WpmTiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8ur551xp5nkfj6icdte9do3ifjekdf78
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C56DB12000E
X-HE-Tag: 1797930442-986716
X-HE-Meta: U2FsdGVkX1+AwwZFrmO/97A1H09I+syuxrS0olIPGs9vNIr+bqzf8MPS/J/F8OHJUKxOiiJfE+58pz0/5bqHDqPnIhTs0XBfByKJu4miP9yBhF0+dUYLtO6rvOSXDGZNkbxTFBTMVrKQUmoTCsPgLrwAY+iUOtfuKxESpmC/HigCN8GqIyxGrAABomayCaQGeYgRekrxUmXIW/tMbbRXnn1DQnli8Ju8Gkl6iSoK4PBJQ7df2hGVW7iCr7kqQrmQ+J1dHtH5AzSBezcCgQ4DMTlgf4hBcOnitkkcgam3qxWDcVSa7Fts65INsDmsDTevRCHC2aent6U8pHJOsplCVnrrvqS8+sUXBJtQaZzV5FN3yvQ3Uy3IE6ohIMlAaQs8fzH5LwfEl9/0PKEaQj04oJxyi3lR8nUFtsjD/vjPiMSu9/JtRlFObdbm/dyLXvMS1+bR/yXH7fagu5XebNWM+L4ZvgLaEb5dfju/WU7UKdxB9fjFnhOUHwnZpF5vmD6prQBWMY5WmZZVBYj60oMXvjtP059q1SSX+0/GxjHMNDw/kggqoh/xDVZovTQf1UaWdct6QBfrDz7fedQeQ2AJVFeHP0GUpUfr7RThDRi9Ybj1i+SBrFi3FhY04sJsX+jNJzA89zmnYtY2ksW3iL7ASapP8oUhU+zyZwFMV++vCC7hzigpJZGw0ro3RFA1nUTm/mqgprcxeZUpD072tkbaiyUUZ3mf+Zj7SLaJjHm3mkjh5mxaRfyjOC5vXDoYnH9/D1rfjJoKg0H0a99pexZmrbfwiQc2Fcc4puYdZHwHgOgY60sni/38y+Q4166xv+YhuLMmNviLooUx2XodKyNWOdByJc1uGk0gJ4bp/WbbgIDNzwQ7pANC33UhTjF5Fkr+7aNUfe+OEMnRdNmEC2L2tm7z5Mv48R3Hr5ozYwd1V9Gi5sX1VSux4VfcFOvLpVpwKvB5ZAE5xZE3AxTPi7S
 5Zs4a601
 qfRHY8h6UQduPY3Z4aZJxH1j86LwoK4TQq9NMb0K9vMBWs262ByoIfcQGUIBJlywr8vR8yYz6ANTfY8Z3he+qX6gFdsRcA+8TKVARRtktEo+ZSBo3SpJGPZVfvfB+RksoQF1aONmbw62eksoazNFbw1Ccbcef2h+uF1QC6uMSVm89Vs3cMHf5VBRDNsDvGyb0+a7YauOor0o8xL20X3M3YeDqgHHF0/z9ZincZpM/F6uhSXG/Gpdt4TtVvozCadaZ50lAuBKPBAK6PiHU3lsU+b6XOU2CXFuoXARW8nmhAyMwXhcBqCbfKVjbaF62z0RARCSpXKZLljGajVYXtnsEQjxDNSA++i369Y35Fox6bWpEnEdkr9jhoWju+8kDfn+DofeijOVzZizQ1zRiJnxHj55gPbSa1T9eYyEW5nGoQA1oVVLQYRqp/k5uOmSBPvkiIEh8yFxOp7tYQl1RXQ2TEUlo8arvSfcfM31E54ffxwN6dq3rpUgGEIJzuBB4i6f9OMVkT2wb0Icb+xratQ5WWKIDaUBDaqxZQa6tRhuzeJYnNBMShMesKeBRrfphmetzCejbiqhWLmfl1jlO8YSr22EVzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:17:40AM +0100, Christian Borntraeger wrote:
> Alexander, Heiko, Vasily,
> 
> can you take this via the s390 tree standalone?
> Catalin is right that we should memset before sharing.
> Can you add
> 
> Fixes: 64e1f0c531d1 ("s390/mm: force swiotlb for protected virtualization")
> Cc: stable@vger.kernel.org

Added the tags and applied.

> Am 16.12.26 um 06:37 schrieb Aneesh Kumar K.V (Arm):
> > The comment in share() warns that sharing operates on whole pages and
> > can expose unintended data to the hypervisor. Memory whose previous
> > contents must remain private therefore needs to be cleared before
> > uv_set_shared() makes it accessible to the host.
> > 
> > The common CoCo allocator masks __GFP_ZERO because a private-to-shared
> > transition may modify memory contents, and currently clears the
> > allocation after sharing. On s390, that ordering could expose previous
> > contents before the clear.
> > 
> > Clear the range in set_memory_decrypted() before calling
> > uv_set_shared(). This also establishes the zeroing guarantee that
> > subsequent patches will use to remove redundant caller-side clears.

The commit message does not entirely pass for a stand-along fix tough.
Whether e.g. this wording holds?

uv_set_shared() makes a page accessible to the hypervisor with its
current contents. dma_direct_alloc() and the dynamic SWIOTLB pools
clear the pages only after set_memory_decrypted(), and the atomic DMA 
pools do not clear them at all, so the host can read stale guest data.
Clear the range in set_memory_decrypted() before sharing it. 

@Aneesh?

> > Cc: Alexander Gordeev <agordeev@linux.ibm.com>
> > Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> > Cc: Heiko Carstens <hca@linux.ibm.com>
> > Cc: Vasily Gorbik <gor@linux.ibm.com>
> > Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> > Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > ---
> >   arch/s390/mm/init.c | 7 +++++++
> >   1 file changed, 7 insertions(+)
...

Thanks!

