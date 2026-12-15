Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3B8A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9EMDFqb
Received: by kanga.kvack.org (Postfix)
	id 2DD456B05B3; Tue, 15 Dec 2026 06:38:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 294496B05B4; Tue, 15 Dec 2026 06:38:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 107B06B05B5; Tue, 15 Dec 2026 06:38:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 84DDA6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:38:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F36461C4946
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:11 +0000 (UTC)
X-FDA: 85546018782.08.F2234C5
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf12.hostedemail.com (Postfix) with ESMTP id 76C5240014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:09 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=h9EMDFqb;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf12.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797334689;
	b=lC7OEW76eVKsEryyOWLMnupcZMz7c8k9ddpW8Yddghrk7R5Q7Q1OiGJHaBrLnzs1FWBOpw
	iVoNbgzbalt7q66JTGjfctuySD3ao6khGU/2c1cci5ZRqqiZnMdt5sU7bitnC5kV582oJZ
	/YGqPdgsJ7b3LERCk7c/xf/toa49Uc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797334689;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
	b=241lWGyKmqE6odMWFjrxoiklUPO6dB3nyqxFBsTzS3oSOMSbemUo/Wf/hxnSkDuvDoG/Wp
	1BOFA8NuxGQZOjiJIAv0zeLbIgWpb4zeauxfMmX85P7IyXVclKMj3r3Mx5zvdz23nj5U8S
	0AKpZJ2iUR1Xy8HnLfX87pH2t2r9bTg=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b=iRh758Qg;
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=h9EMDFqb;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com;
	spf=pass (imf12.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAdLAp4029505
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GZ5JSvU37l4
	DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=; b=iRh758Qgn9sY3ErzJTdt0PFxEkZ
	XHaYxSAKCq/UdS83q/srEIXUoSubeIb0c9pt0+kzm34kv2xZMd8aA+GjSKsgkgRl
	N1J/ndVN7v5Fq9U2sjK1Zzah/aKLGwcjikTeDons81n6H8f+ee53bxbQ0wwCiJ/v
	khzozS+VRUkz0chtjcNGyh+lXpUEGn85aLR1E+eOakGnnzAHY8vZA8zRihm3jUBM
	VXpWY4SjFdue/jgPFEfhcV1/ZNGD/jFqXdW0ACHxBZfzU9zZkYMp4bCC7aRAFxg0
	OzjP7M//0Em4HQQNiM1cjkLEA8J0g1eRSv9BxPw3BlU4TCa5g923bwW6V4Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09jgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:08 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so1172601eec.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334688; x=1797939488; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
        b=h9EMDFqbtr2CcOJHYITb6df/soDk3NMv6UmAiImeWOlvNZ4PMtqj18NxqitO0QpIyw
         Ra5ZASYS6L/ctQVIU4fAUZbT+lS6SOHZyGlSkcLtOBoTzsTwO1ZQhniYGFzGvvnhsLac
         Mz6XahEQ/zVeRJvMBbE4Lf3nF2gaXNy44db4VU0a4vI0IRiC1ZSab3e5S6qClCXZM1HP
         QPISJ5nFfRzKpFzy1rPloZP0Trwv8/1GMl0orXzJqSk0SKrjAiTGqYIbosOdq4qkhRc1
         YLRQ5VfntlfFJQwqnApfPDlpzjISw5kuAbsd5EZ0uTfU+zSBsiNgd06hzoHAhUXLBINg
         MPIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334688; x=1797939488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZ5JSvU37l4DH3AdUQj3RbwcKgxMdZTkLx1eajOPjOs=;
        b=S4t9/4yY6b3j/Skygr0amcYRPLi6qzaBkVc70TPQnBD9HMYG8O2nCed5yp1TFgvXN7
         ZPMiPqGNumRIZ+IrjvKw0IZCqz8hJZCSt8RePY0POdJ2W/vO/UTG1vAaHNctnj8xmaMr
         fr3GnJ6ZQQE+WD5xkfGQ8GdFE3riGf+WxLDO8EGi0tfMbkjohuPKubwmb99BjmE5JPpF
         nIAxDE7clpQQ2C76VES/h8XZPsTPK5rtiuT+aZD3mePhJK4s6qE7sqFh9bxOQVnrKxZ1
         LivlbhdrXFfdPm0FHQ838AKhPX61QQ3bYo5HL2MSurgr/OLcawjQPdmkXAKBYbRYFwap
         W1UQ==
X-Forwarded-Encrypted: i=1; AL+hErFKJb86GGsgKQd8VdsVntX0pHNDZgVAFQkkAx4EG8a/Q0piKjz6nMluYiG4vlaPFKiHrHZ6v0wC8w==@kvack.org
X-Gm-Message-State: AB4q+uFfgG3l/vE0kV5XuQ29oDcKfIABQwuZbvDj/BrCoDdd8bzvUIVn
	yHSKJtWMmhpmP+EX/pECPsuk4PejiA3MN/XVMiJEt/ZcmPRawQqeM6csfrZLpE3GX5sk8FJA0hn
	7RYroGQvwrwalLwaToWDFUVAcjZMal/CXdpSLklNfF1nklkVHbaDN4A==
X-Gm-Gg: AZFdTZdkHGt4TMhtyrs7zh2IT8dfLk5O58cAyOGRWwvZDTYVKAy/JQgJMfrt9//JdO7
	czu2OOeQwAt7+vnRG/Xk0I/McjQPUPe3vMKrWLYxx6/AvSL/XJZhgZXkZWIozs6G8DANtAoUPAa
	1HeFf06gb07CyK9FPL64KWqdgVci9M8SqIooYvSrB2mbAts+lgrNSEwM6h0+oPJVIPx9Noedzig
	lizo4Rm57tRVUimGy7SckayVOsabZAum/Teo8CWBVA7YrPvP9gFFTXiDMDQ86/YKXdGZIpTUhMc
	M1Wzjpc/4uNUvY/v66kkXHKU95usIdem/kzK2uNMtJf3mQEMRVeZgzKQccjJDUh5Y6v1/DH/Occ
	7qSu0zBpMTkK0BWIqLy15QBbePZHf0e+vkyRgG3MP9uUJQUvKvZ0RbTz9JhTUbJS6H7QCs0FbvX
	nvJnhbrOIlr4Hcse58GfhfIN+bRjQzyQ==
X-Received: by 2002:a05:7300:2d08:b0:386:b429:fe0 with SMTP id 5a478bee46e88-389fc9490e9mr11530521eec.16.1797334686316;
        Tue, 15 Dec 2026 03:38:06 -0800 (PST)
X-Received: by 2002:a05:7300:2d08:b0:386:b429:fe0 with SMTP id 5a478bee46e88-389fc9490e9mr11530306eec.16.1797334683987;
        Tue, 15 Dec 2026 03:38:03 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:38:03 -0800 (PST)
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
To: sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, georgi.djakov@oss.qualcomm.com,
        djakov@kernel.org
Subject: [RFC PATCH 2/2] mm/damon: support migrating to a specific zone with migrate_{hot,cold}
Date: Tue, 15 Dec 2026 03:37:57 -0800
Message-Id: <20261215113757.1239042-3-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX31mShrABJKXX
 BSry5Sl1IqamOMfQL0aUImDgxLcdG/VirCTk7t6XsYb/2KxFQvLBRg3D6/N05XrI37xfW2Lk/K3
 WGhiyhBqckEWAJ2+559hNhFosT8Edyg31/Dah159BY4Nokuh22XAr/dS6fBQ9uWS12Tj71xIDAU
 XulHH7+mAUeqSwG9NQno3QS7geXuC9zqObayKJgtunUhJxJXlByFz7JKOvQXwY0plOF6SYx5ZGy
 GE6XHRxJXrIJVP0Gq9AMdfFRofLbhDae5xHTnBCQdPtJJXR164/X1IGl06IyzZa8H9vw7cVMT8A
 2zG848NC4FnUs7D86TYt44hcbM0YiqjySOb/dwe5tjVIbBXWUXdYVcXxG0YtalpWxK1ZaWAZwfT
 6Ej/M/c2J3nfgau0apBpHsDeTTyIFho72DRWw3kjkBhM6lPARUxQhGVsWxP87cwnYdlRNIgH6YQ
 3/ptexIYgrIsUN7GjcA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2126a0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=D52ax0ugHhVoEP9dWsUA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXyGMZN7wt+1Uy
 oF998hJuZ35euMinkqKKQ8LnNOKthszt0zLOdBMevh26ZEOnA9iySyyEyvU7mPBA5T0D5gwtb9i
 07Ov9FBhSI24rSc1s79G7xNjpiP5/34=
X-Proofpoint-ORIG-GUID: 9zU58QrQc9Hd6f0ogmua0_MJR7a3rNXc
X-Proofpoint-GUID: 9zU58QrQc9Hd6f0ogmua0_MJR7a3rNXc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3gtw6wzaxoji95gicey4obwjhy7t1kua
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 76C5240014
X-HE-Tag: 1797334689-264629
X-HE-Meta: U2FsdGVkX19og3rdaMcGxV2dsCnOO3g+nrTllRx+tL93OO1vq2Ic6hxn2J9lOnBw7jnP/vQKsaDEYu4O3nXIhmI9Rjrd1eZcmaSinHQcdEXK1zTLOyp9vx7J7QFvRDSp2aAt92tMDMagfXQeSYZkCP8pwgTW8Drv0nCI+kuYXHJWuKj0pOY3GwC58ag/SkLYFviuTr36R6SRS1O2k52i3YCbgsJrCQDQuG/FpgZCsKoowGU8QZbbgeFqqt+yLplZUxjd1bNltccSVbnWd0e2pfaKRjy+OZVmVEUO3vxsRFcNFISxNKxVhCjUsr46aULk+nIiDtnmfRvtR8E9MH8Kh6kBm3uidO8wnIjutGicEOZXiTVoQbwEpjqyFaJEcMKL9MwE4A0RVkfmZM0l2cGwpT51ZVIURTWnz0Vr4Q0AYRo9Ju3nwpla6zqiw1fZqoLW+LDzYGVv5CgEsD/k4KpSCNknPsp1qztznHqltaPQprXQ6PpY9FVASsSguUlZJuv5CuozzhqaCn5mOQ4jLqDFMPABbqTX4rG5jGtB2hjCXqU+eHYODOV8psxDSPUzIWSe1xzKKX6YmQ8EbaljOG5ol/IPKi3TyAGNcZmoVB/Nby1WFXcH7kqb7xA7K8RIEK7MXom0uIK1YDxLHOPiUOsNrrYdYUKVwtMMCnmKiv/VkMgHVkC7hTbS1JAVcXrzZKPazBBaQtKv4vke1kGkdq5hmv8EruC/i5WQjiEwTPhA22/nrFixDATQHQXp7zmS+gDLHb2uX1ZlLYmh/bhyEp8o/FdQRzx9mJX3BJsEPEkzyemvZzoKqbXHOjLQxMUQICTJI8JNQUIXicsfvgw2ma4Fktc6lUBNNFpiFF3prn/r1vXXEqGXJU1zeymvHdTrHM1E+cNyYnlji1RFi9GP0frbGGWuZ5nr0Lk2ob2+YpXQyXpOfUVg+OJMnMJVzyhYTjYeB5gsK/mCUJSgO+nydXL
 VZjXPS26
 CCyEng8vbR93SIDoHpO0FuX2baJ9GxtRqNMfICnHf1UcXBXpt0WQLZpz+OWbrO7C1rv+RQbhqklLt8pJn1lqj8hmR+3NYLgawdgfgHza3tIIM/Oy48JXZu/QpuJZuYYjz6fTVIahRKsk5F0jBsUcpz2UvbcYUhlZ5ViwkkCPvftqQG+Fm7xR9aha0ve7WnUkqQ/yqlpteajY2/HAECzo7i5Jt2JAER/hkKaulOwzMgd/kvKTOqrZfNPn/ZSyQYyitAhsAK7ccvC48gaJ7+t2qwK19eiGbZBr+qhqB0KTiXHghfeb4vIMQkMoPKJEaZ4L8tbi2Bv3TEVaN4XDg95ZG+mcQO9+THboUo/lVYNZXVPN9IOMnYmiehIIveO4kw0emKFw4We1a9Jyv2fzstPQt8fYJOUJ8BNmzW+u1ouYCng9nGvZ86PcEeHMJNf4XsL13O++eWwEDw7Pb5hRRR20RlH6zhI7H+AxjbBK4J+4w3K6Eyfy57dzbwpl1RF5u5pI9xDgXLMc4JtcTJnlndm8hg9i31w8FNBg3LmlkP7SkXgOsaUB9+vMsAruakWMFrMcUDzNKElGjY7LlFBDVOJ7+4l92Hn+OVXcCVPeUYuJqBaEe4lD8+PhRCvNAGlUsmGjz/cQ5pQ8HuDSOZw1yH8BgJjnJteRHPKetkUgTDqEO8Vo3vhTxO2sDMWCyEMl+NtAvuf6i3uSDP9xvoQCXTUWydIiKEJWguFGsi0rPdXTOQpVCixzaaUeX+ErI1N96TYWvPJZuC9i907kzRX4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS migrate_hot/migrate_cold can steer folios to a target node, but not
to a specific zone within that node. On a single-node system with
ZONE_NORMAL and ZONE_MOVABLE this means the migrate actions cannot be used
to rebalance occupancy between the two zones: migration to the same node
is a no-op, and the destination zone is whatever the gfp mask prefers.

Add a per-scheme target_zone that, for the migrate actions, caps the
destination zone of the migrated folios. It is plumbed down to
migration_target_control::zone_idx, so the pageallocator places the
destination no higher than the requested zone and falls back to lower
zones if needed.

With target_zone set, the operations layer stops treating same-node
migration as a no-op: a folio is skipped only when it is already on the
target node and in the target zone, and migrated otherwise so that it
lands in that zone. This makes intra-node zone balancing expressible as
an ordinary DAMOS scheme (e.g. physical-address scheme over ZONE_NORMAL,
action migrate_cold, target_zone = ZONE_MOVABLE), which is the capability
needed.

The target_zone defaults to DAMOS_NO_TARGET_ZONE (-1), which preserves
the existing behaviour exactly for all current callers and schemes. The
value is passed straight through to migration_target_control::zone_idx,
so a static_assert keeps the two sentinels in sync. It is exposed via
the scheme sysfs directory as a sibling of target_nid.

Signed-off-by: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
---
 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 24 ++++++++++++++++--------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 7 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99f57add0106..9136d496ad6d 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -532,6 +532,7 @@ struct damos_migrate_dests {
  * @wmarks:		Watermarks for automated (in)activation of this scheme.
  * @migrate_dests:	Destination nodes if @action is "migrate_{hot,cold}".
  * @target_nid:		Destination node if @action is "migrate_{hot,cold}".
+ * @target_zone:	Destination zone ceiling if @action is "migrate_{hot,cold}".
  * @stat:		Statistics of this scheme.
  * @max_nr_snapshots:	Upper limit of nr_snapshots stat.
  *
@@ -553,6 +554,12 @@ struct damos_migrate_dests {
  * @target_nid is used to set the migration target node for migrate_hot or
  * migrate_cold actions, and @migrate_dests is unset.
  *
+ * @target_zone optionally caps the destination zone for migrate_hot or
+ * migrate_cold actions: the destination folio is allocated no higher than
+ * this zone of the target node, which allows migrating pages into a specific
+ * sibling zone of the same node. Set to DAMOS_NO_TARGET_ZONE to leave the
+ * destination zone unconstrained (the default).
+ *
  * Before applying the &action to a memory region, &struct damon_operations
  * implementation could check pages of the region and skip &action to respect
  * &struct damos_filter.
@@ -562,6 +569,9 @@ struct damos_migrate_dests {
  * If &max_nr_snapshots is set as non-zero and &stat.nr_snapshots equals or is
  * greater than it, the scheme is deactivated.
  */
+/* @target_zone value meaning "do not constrain the destination zone". */
+#define DAMOS_NO_TARGET_ZONE (-1)
+
 struct damos {
 	struct damos_access_pattern pattern;
 	enum damos_action action;
@@ -571,6 +581,7 @@ struct damos {
 	union {
 		struct {
 			int target_nid;
+			int target_zone;
 			struct damos_migrate_dests migrate_dests;
 		};
 	};
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 47295ac44408..0ac88a5f434b 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -789,6 +789,7 @@ struct damos *damon_new_scheme(struct damos_access_pattern *pattern,
 
 	scheme->migrate_dests = (struct damos_migrate_dests){};
 	scheme->target_nid = target_nid;
+	scheme->target_zone = DAMOS_NO_TARGET_ZONE;
 
 	return scheme;
 }
@@ -1581,6 +1582,7 @@ static int damos_commit(struct damos *dst, struct damos *src)
 	if (dst->wmarks.metric != DAMOS_WMARK_NONE)
 		dst->wmarks.activated = activated;
 	dst->target_nid = src->target_nid;
+	dst->target_zone = src->target_zone;
 
 	err = damos_commit_dests(&dst->migrate_dests, &src->migrate_dests);
 	if (err)
diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 2b5026ae38e8..2330f641de42 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -15,6 +15,12 @@
 #include "../internal.h"
 #include "ops-common.h"
 
+/*
+ * DAMON's "no destination zone" sentinel is passed straight through to
+ * migration_target_control::zone_idx, so the two must agree.
+ */
+static_assert(DAMOS_NO_TARGET_ZONE == MTC_NO_ZONE_CONSTRAINT);
+
 static bool damon_folio_acceptable(struct folio *folio, bool monitor)
 {
 	return folio_test_lru(folio) ||
@@ -417,7 +423,7 @@ bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio)
 
 static unsigned int __damon_migrate_folio_list(
 		struct list_head *migrate_folios, struct pglist_data *pgdat,
-		int target_nid)
+		int target_nid, int zone_idx)
 {
 	unsigned int nr_succeeded = 0;
 	struct migration_target_control mtc = {
@@ -429,10 +435,11 @@ static unsigned int __damon_migrate_folio_list(
 		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
 			__GFP_NOMEMALLOC | GFP_NOWAIT | __GFP_THISNODE,
 		.nid = target_nid,
-		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
+		.zone_idx = zone_idx,
 	};
 
-	if (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE)
+	if (zone_idx == MTC_NO_ZONE_CONSTRAINT &&
+	    (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE))
 		return 0;
 
 	if (list_empty(migrate_folios))
@@ -461,7 +468,7 @@ static void damon_putback_folio_list(struct list_head *folio_list)
 
 static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 						struct pglist_data *pgdat,
-						int target_nid)
+						int target_nid, int zone_idx)
 {
 	unsigned int nr_migrated = 0;
 	struct folio *folio;
@@ -488,7 +495,7 @@ static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 
 	/* Migrate folios selected for migration */
 	nr_migrated += __damon_migrate_folio_list(
-			&migrate_folios, pgdat, target_nid);
+			&migrate_folios, pgdat, target_nid, zone_idx);
 	/*
 	 * Folios that could not be migrated are still in @migrate_folios.  Add
 	 * those back on @folio_list
@@ -505,7 +512,8 @@ static unsigned int damon_migrate_folio_list(struct list_head *folio_list,
 	return nr_migrated;
 }
 
-unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
+unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid,
+				  int zone_idx)
 {
 	int nid;
 	unsigned long nr_migrated = 0;
@@ -534,13 +542,13 @@ unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
 
 		nr_migrated += damon_migrate_folio_list(&node_folio_list,
 							   NODE_DATA(nid),
-							   target_nid);
+							   target_nid, zone_idx);
 		nid = folio_nid(lru_to_folio(folio_list));
 	} while (!list_empty(folio_list));
 
 	nr_migrated += damon_migrate_folio_list(&node_folio_list,
 						   NODE_DATA(nid),
-						   target_nid);
+						   target_nid, zone_idx);
 
 	memalloc_noreclaim_restore(noreclaim_flag);
 
diff --git a/mm/damon/ops-common.h b/mm/damon/ops-common.h
index aabcf09ff501..6e203f4f6961 100644
--- a/mm/damon/ops-common.h
+++ b/mm/damon/ops-common.h
@@ -28,7 +28,8 @@ int damon_hot_score(struct damon_ctx *c, struct damon_region *r,
 			struct damos *s);
 
 bool damos_folio_filter_match(struct damos_filter *filter, struct folio *folio);
-unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid);
+unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid,
+				  int zone_idx);
 
 bool damos_ops_has_filter(struct damos *s);
 
diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 4104b8eb76f6..335ef24c9655 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -379,8 +379,15 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
-		if (folio_nid(folio) == s->target_nid)
-			goto put_folio;
+		if (s->target_zone == DAMOS_NO_TARGET_ZONE) {
+			if (folio_nid(folio) == s->target_nid)
+				goto put_folio;
+		} else {
+			if ((s->target_nid == NUMA_NO_NODE ||
+			     folio_nid(folio) == s->target_nid) &&
+			    folio_zonenum(folio) == s->target_zone)
+				goto put_folio;
+		}
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		node_stat_add_folio(folio, NR_ISOLATED_ANON +
@@ -390,7 +397,8 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
 		folio_put(folio);
 	}
-	applied = damon_migrate_pages(&folio_list, s->target_nid);
+	applied = damon_migrate_pages(&folio_list, s->target_nid,
+				      s->target_zone);
 	cond_resched();
 	s->last_applied = folio;
 	return damon_pa_core_addr(applied * PAGE_SIZE, addr_unit);
diff --git a/mm/damon/sysfs-schemes.c b/mm/damon/sysfs-schemes.c
index b0d07994f6c0..053a53079199 100644
--- a/mm/damon/sysfs-schemes.c
+++ b/mm/damon/sysfs-schemes.c
@@ -2319,6 +2319,7 @@ struct damon_sysfs_scheme {
 	struct damon_sysfs_stats *stats;
 	struct damon_sysfs_scheme_regions *tried_regions;
 	int target_nid;
+	int target_zone;
 	struct damos_sysfs_dests *dests;
 };
 
@@ -2385,6 +2386,7 @@ static struct damon_sysfs_scheme *damon_sysfs_scheme_alloc(
 	scheme->action = action;
 	scheme->apply_interval_us = apply_interval_us;
 	scheme->target_nid = NUMA_NO_NODE;
+	scheme->target_zone = DAMOS_NO_TARGET_ZONE;
 	return scheme;
 }
 
@@ -2704,6 +2706,27 @@ static ssize_t target_nid_store(struct kobject *kobj,
 	return err ? err : count;
 }
 
+static ssize_t target_zone_show(struct kobject *kobj,
+		struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_scheme *scheme = container_of(kobj,
+			struct damon_sysfs_scheme, kobj);
+
+	return sysfs_emit(buf, "%d\n", scheme->target_zone);
+}
+
+static ssize_t target_zone_store(struct kobject *kobj,
+		struct kobj_attribute *attr, const char *buf, size_t count)
+{
+	struct damon_sysfs_scheme *scheme = container_of(kobj,
+			struct damon_sysfs_scheme, kobj);
+	int err = 0;
+
+	err = kstrtoint(buf, 0, &scheme->target_zone);
+
+	return err ? err : count;
+}
+
 static void damon_sysfs_scheme_release(struct kobject *kobj)
 {
 	kfree(container_of(kobj, struct damon_sysfs_scheme, kobj));
@@ -2718,10 +2741,14 @@ static struct kobj_attribute damon_sysfs_scheme_apply_interval_us_attr =
 static struct kobj_attribute damon_sysfs_scheme_target_nid_attr =
 		__ATTR_RW_MODE(target_nid, 0600);
 
+static struct kobj_attribute damon_sysfs_scheme_target_zone_attr =
+		__ATTR_RW_MODE(target_zone, 0600);
+
 static struct attribute *damon_sysfs_scheme_attrs[] = {
 	&damon_sysfs_scheme_action_attr.attr,
 	&damon_sysfs_scheme_apply_interval_us_attr.attr,
 	&damon_sysfs_scheme_target_nid_attr.attr,
+	&damon_sysfs_scheme_target_zone_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_scheme);
@@ -3070,6 +3097,7 @@ static struct damos *damon_sysfs_mk_scheme(
 			sysfs_scheme->target_nid);
 	if (!scheme)
 		return NULL;
+	scheme->target_zone = sysfs_scheme->target_zone;
 
 	err = damos_sysfs_add_quota_score(sysfs_quotas->goals, &scheme->quota);
 	if (err) {
diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 170f77f74e84..0d2aee993bac 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -994,7 +994,8 @@ static unsigned long damos_va_migrate(struct damon_target *target,
 
 	for (int i = 0; i < nr_dests; i++) {
 		nid = use_target_nid ? s->target_nid : dests->node_id_arr[i];
-		applied += damon_migrate_pages(&priv.migration_lists[i], nid);
+		applied += damon_migrate_pages(&priv.migration_lists[i], nid,
+					       DAMOS_NO_TARGET_ZONE);
 		cond_resched();
 	}
 

