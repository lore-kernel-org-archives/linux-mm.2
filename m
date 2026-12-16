Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDD91606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 07:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DK3w93o2
Received: by kanga.kvack.org (Postfix)
	id EADB36B05B2; Wed, 16 Dec 2026 02:38:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65456B05B4; Wed, 16 Dec 2026 02:38:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D73DE6B05B5; Wed, 16 Dec 2026 02:38:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B03F96B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 02:38:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 433ED80237
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:38:30 +0000 (UTC)
X-FDA: 85549043580.21.09E4071
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	by imf26.hostedemail.com (Postfix) with ESMTP id B39A0140006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 07:38:27 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=DK3w93o2;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf26.hostedemail.com: domain of shivani@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=shivani@linux.ibm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797406707;
	b=QUiVBcgUvyQCrwyAnKAUA/uyxDqocCehR3mFH/jDM0K+XIGidNNZEtCWKtmm0RnXBQ97ZL
	tEfGrsR7I0z4pAMbSTtX8zwvK8iN2qb68VTsqbcpONxssejhK4HhPGjyYXX8cWQti6RO2r
	cGjp3aCTkv8PHyAeH3+iJZnR0kWGYXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797406707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C/isC0tO4rhReHw+IRZ8ChYLYDsQAiMorJUA7Qj28e4=;
	b=bf/qaUUTfYyaNg9bEhHU4qeaWLJOEghxkso40U2nxU80CBaP513koMVGU/Q+Wip3U6O/Gi
	dbaanAlSm4yrFArhsF9XuvFJi8KQzibT41CTjTxp0EVYsqoRTis6ws69bIuYDIE+2XbD0F
	ov+ir4wzWTNZ+ZvpsvSVc6JbVaGqhg8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=ibm.com header.s=pp1 header.b=DK3w93o2;
	dmarc=pass (policy=none) header.from=ibm.com;
	spf=pass (imf26.hostedemail.com: domain of shivani@linux.ibm.com designates 148.163.156.1 as permitted sender) smtp.mailfrom=shivani@linux.ibm.com
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20HbW2476551;
	Wed, 16 Dec 2026 07:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=C/isC0
	tO4rhReHw+IRZ8ChYLYDsQAiMorJUA7Qj28e4=; b=DK3w93o2MPaekRxDo83xwi
	C/3WDsl08qwT9u2A60cV6A5b/SNkLtXecCr6rxdP5BZAvZJtCwsKsyjzfnTNQ36P
	QPdlaFRo5M5b1TbI/hMsn3KDS81jy4LuvdEgzEbb7G61bUb9NuyUqGmgyixBq2FQ
	KwOZDO6tiIKzipqZhJEky/+RscM72vzlfhlh39C9DdGQANvZPKn+RFdIz41F3KKh
	Tk1ZhNtNXFqbmJLrXU6BQAfiKBjASq7VVTCXUTBt0/BlBwaZliFOenCqpSz+nMyF
	XBNavWv/7OgiXlA2ljcP+rBpZ1GxLQ+twVkeM3HJt//SaAjb7JgNKedOKZNMzFwQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjps5y9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:38:15 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7AoAO2257197;
	Wed, 16 Dec 2026 07:38:14 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcb9snm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:38:14 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7cCCn23724660
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:38:12 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B82615804B;
	Wed, 16 Dec 2026 07:38:12 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DE1E458055;
	Wed, 16 Dec 2026 07:38:02 +0000 (GMT)
Received: from [9.124.218.215] (unknown [9.124.218.215])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 07:38:02 +0000 (GMT)
Message-ID: <07a7961d-9707-45b5-b944-7680e8db0313@linux.ibm.com>
Date: Wed, 16 Dec 2026 13:08:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] powerpc: Implement cmpxchg128()
To: "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
        David Laight <david.laight.linux@gmail.com>,
        Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        "David Hildenbrand (Arm)" <david@kernel.org>,
        Ryan Roberts <ryan.roberts@arm.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
        Kevin Brodsky <kevin.brodsky@arm.com>,
        "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
        Usama Arif
 <usama.arif@linux.dev>, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
Content-Language: en-US
From: Shivani Nittor <shivani@linux.ibm.com>
In-Reply-To: <20261210134202.1595683-1-nysal@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: GzRin_8WG5iIQyfogh_URh5xNrcg3r7p
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b223fe7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8 a=mDV3o1hIAAAA:8 a=N6iGPqatvn0fOt08pU4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX5fce98/PN2P5
 VaP+XaZeHsJoPqx11pN9VE5ouYMwCCPEnRbM4NQ3/bYSt2ssA+C3O1mx82+kiGyQZWsu7yKc1nT
 3D5l+uMiDZ4EAd4RQlBkwkTz4JB8cHE=
X-Proofpoint-ORIG-GUID: Dzl1bugM0KKRdshMDgh3JWBJXzjtvQgy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX/n+Mjw3sbkDZ
 bIpsi2IWZ7XQ0FKjibIogT6iSLgRI9Jgi9mrHPqcRimqNaBxUVnxl9Jj6j5s3j8Q7b+qdSBME5j
 b26QfEeIgJfRO2hk/WbR7BzqTXT9zQNtVPTnhljjmuspYLK/+z7YGO3VIXiG+hjwFEXb0me9Rr1
 PIDwV9YF2LWMpK6SXyQgEZEkywAJsw8ZyRpGSc8yZKn6viknT2HkGb19L7U+IMfnKtcWDksCWMo
 yw0SJEoc5+X0adButUcbix8Tb3aR4qOGPA6mldfcMO+nbNlbpOGLu7mztftfQ1ATzPigoY/ah53
 YFsOGck4ABhYzCe3HU8Ym2f23/m+9bi1bCzvu0gbR5w70LpzgR1T8/19yq2cb05p0XqqEXSFh7z
 3O85VQ1SQOBYle+VlFRt1zCK1rjTTeDE2S/2X+uLnHxib2QyXII7xMNeYoaySKXlJ1/V/QW+OsB
 1PwBK68Gw96WBSMsPWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160029
X-Rspamd-Queue-Id: B39A0140006
X-Stat-Signature: ahctt8zkohf5f3u6zstpuu1qa4mb4cm6
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797406707-10790
X-HE-Meta: U2FsdGVkX1+D2e3IpkAicOSubUW+HiFa+C9vGDjPHql6imgCp22huxEgJ2NXh9W9jiTlPUuG6AE00u6nTlomLzOCcrITAf79Uw4ZHtR091+kCN5lP2S00LXTPqjithuVwBmvt/qpgZZdgFsgiESCgXAR7JDxDF7v9NG2rjLUhquQUxH8DXgGNAPkGy+6iOIC3TMO2p6zrEoxh56EHfpxuhS+JjSXyBgxVmklSXrZVpYIZPBIsTj3xv2b5LR+tClJ+zQGi1i9hM7aOb96dEsMv6dUPB7JJDvscttTXi6+CzsKgKSC6KbD+2g1NVUMOTeZbwndDL1//5mEPZJ2Wx85hELxdmxQf36lGFcSgfWY2zrekjHYB+Xs49lNE+KcQ4233U8GyLiIqvksuLyJUk2XoXEpYWzCA1YuayacobQqYDkW8GJpDCm/hAKbtnKdDMf9qm0IgyE+AQYk7sReJFz9KLOc2dx1wuRP/SaBiQQQXoEnIaHjljY0KoZBMO8PNbSdnNXf/o+cY7Y66Vmug7R/hkaxcW5EqvrEmmneMaAuxTyH+C0XhFoXvt5mlovW1q5UzbudegkKb/8zxh8a+uxzCea5kx3iKcVvWUXhQ7X/azsgG93IfyEZL05jdUqvSBAdag25ZkC2WlO/CLTbTHbL+gD3L1HOKvQuDM9mkURu2XkjFk4HgqRn5SRFtHOWHSrrizz4ZeKxrVIayg+8DVVIOmECgFKW7YP4yhXdmT88rAHtHZzBE6fsUjg2rwk5EUlMFFbDRoYaDyJQngjv2obUx/gScHuyUml0HJK0b8oNYZZD2aoTf1CKskhOe91HYWPTwb4tJyBAv2Y2u0/eWinIw86Ir1WkM3673M9xCBH6rdPJpI8IeFxpYRgh9oeVZVrHpbBjmP9sqlLXSWasYnQNc2AXTDOBAKCU1+u38/MVsn8hbuCJvDK2RZ6fp5i+MMkUCLis7YA6jPKZMdHjEmY
 imw7fWa6
 lHbJYLGBUE6DfHInYTEpK013uCenlKI9vWWsPmqNp63nnUr4DbqrGR0arqCmydq4R+LXcSjfSEz3Rq+2ChpjssijBpGyrspsXc24Qf9QjtxQe3fcuR+VQVw5MJu/98+dUnjZf3neKMiSj+EMiuXx0/a4nLtBUEnQpEv35fXHeECuTV7ZNx795dXXmPR3Ev1SmI1IEnzG5xhTmOubk5U4ZKS2j10mlreW4njJjsZSAKALbnUbxZ8F5OSKqy0HZAxZeErAJhToK+rWIkNfI/ZkgFyI8R7NigZGbPktSLVCGQF4ppp1LMONJdaEEJN5/PuKROpBNse1+AzTBdkzVQqBNzbXwe+8TbRM9U3agyBORExiCsGcOH5fSet0wSIuOXKZVL/hfLTTHFZ2+j1zv88ewwZXKzM+lBgWQE6C5JkzrQnitQyvDdQsPLV/axn61F6WmCyiOjzHJLuyx6GyDCOuvQNFfpCot0Xp4AnHzD+8mSu4er2nummO1KKzYCr+Ud3h0sTCIyEO/IVZnX9sfZRr4TrsMoqshW0JYAS2THY7ECMAmI01wMWaS02GewuXsKr34OQAyuThfqSE9u1UU7u1hRGLLOVrFIJSG7BT70/yurYfSQi2Yz5zu0CwvT4sDVc+5bClrerhLzk9dPvEFHlTM1sDQ3ZdkbN01XI3UyG0176GqPc2ccW185ySipLo9m5l44khzYh/vOkLzN0YDH55U1D0r8ifNEWVKyoVne6/2JCJ448E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nysal,
I tested the patch series on PPC64 in linux-ppc tree. The following BPF 
selftests, which were failing previously, are now passing with the patch 
series applied:
- arena selftests
- task_local_data
- struct_ops_assoc

Feel free to add:
Tested-by: Shivani Nittor <shivani@linux.ibm.com>

On 12/10/26 19:11, Nysal Jan K.A. wrote:
> This series adds arch_cmpxchg128() and arch_cmpxchg128_local() for
> little-endian POWER8 and later, using lqarx/stqcx. This enables
> HAVE_CMPXCHG_DOUBLE and HAVE_ALIGNED_STRUCT_PAGE, which gives us:
>
> * SLUB's lockless __update_freelist_fast() path (avoiding slab_lock()).
> * kmalloc_nolock(), without which BPF task-local storage creation fails
>    with -ENOMEM, and the selftests task_local_data_race and
>    struct_ops_assoc (timer subtests) fail. BPF Arena kfuncs were changed
>    to be callable from any context. kmalloc_nolock() replaced kvcalloc()
>    in the arena allocation paths because kvcalloc() may sleep and take
>    ordinary allocator locks, while kmalloc_nolock() can run in NMI or
>    non-sleepable contexts.
>
> The lqarx and stqcx. instructions require the 128-bit operand to reside in
> a consecutive even/odd register pair. In the Power ISA, the operand uses
> big-endian register layout where the most significant and least
> significant 64 bits are in the even and odd registers respectively.
> Until now this could not be expressed in inline asm without hard
> register constraints or local register variables [1].
>
> GCC now supports this through the PTI mode attribute [2,3] for PowerPC
> and it will be available in the upcoming GCC 17.0.0 release and has been
> backported to 16.2.0, 15.4.0, and 14.5.0. For older GCC releases and Clang
> there is a fallback implementation with local register variables. A feature
> request to add similar support in Clang has been opened [4].
>
> Additionally, this series enables PPC_HAS_LBARX_LHARX for Power10, which
> was previously omitted in the Kconfig.
>
> Changes in v2:
> - Leave the exchange from Big-endian to Little-endian in C for better
>    code generation
> - Switch to using volatile registers in the fallback case to avoid the
>    save/restore sequence for non-volatile registers
> - Add a comment in Kconfig about compiler versions supporting PTI mode
> - Move usage of PTI mode variable into an anonymous union to work
>    around an issue with BPF self test failures. GCC uses an internal type
>    for PTI mode, which gets included in BTF and breaks BPF program builds
>    with Clang.
> - Select PPC_HAS_LQARX for Little-endian POWERPC64_CPU as TARGET_CPU
>    defaults to power8 in this case
> - Add link to Clang feature request for PTI mode
>
> v1: https://lore.kernel.org/linuxppc-dev/20261125174035.1412724-1-nysal@linux.ibm.com
>
> [1] https://github.com/linuxppc/issues/issues/463
> [2] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106895
> [3] https://gcc.gnu.org/pipermail/gcc-patches/2026-April/712831.html
> [4] https://github.com/llvm/llvm-project/issues/246292
>
> Nysal Jan K.A. (3):
>    powerpc: Add support for 128-bit cmpxchg
>    powerpc: Implement 128-bit cmpxchg fallback
>    powerpc: Enable lbarx/lharx for Power10
>
>   arch/powerpc/Kconfig                   |  11 +++
>   arch/powerpc/include/asm/cmpxchg.h     | 117 +++++++++++++++++++++++++
>   arch/powerpc/platforms/Kconfig.cputype |   5 ++
>   3 files changed, 133 insertions(+)
>
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

-- 
Regards,
Shivani Nittor


