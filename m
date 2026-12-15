Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A961606A331
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyMcx/Aj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy01z6Qe
Received: by kanga.kvack.org (Postfix)
	id 96CFA6B05B2; Tue, 15 Dec 2026 06:38:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 91DB46B05B3; Tue, 15 Dec 2026 06:38:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BEEB6B05B4; Tue, 15 Dec 2026 06:38:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 39C536B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:38:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AC31A803AD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:07 +0000 (UTC)
X-FDA: 85546018614.10.FDFA522
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2A790180004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:04 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b="KyMcx/Aj";
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=Hy01z6Qe;
	spf=pass (imf16.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797334685;
	b=1Ut9P3l9wv7BFKn4yKlKXPI4PsKMfq+Qee+0fwmeWpFnlj2gmluRDwRjBeXXY+fpUyIuKU
	9hD8JOh9rG00zuiVfQGeIHCjMfhp8fLBUhnYPkJtJGj/YbuFjdWfscstpJNk32kty4UvnT
	nm+F0UL5Xvkx7gMMpFT/ywbkUszy6mg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797334685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
	b=eXgrdcPDSpABoCo5gpvttKR8G5a35VE7RtSqCUlSsIvCS0mS6cz05mnpkkwI0kANVzX1cI
	yep5cfKc2Uv/8hvVaRADb+SQQ4vJHsaYpqYkSDt/MRvmllzs8wV2UOwlsRAgbWeMiskO6Z
	8vSkXRuN+5KzX/HTWB8j93a17d6emn8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=qualcomm.com header.s=qcppdkim1 header.b="KyMcx/Aj";
	dkim=pass header.d=oss.qualcomm.com header.s=google header.b=Hy01z6Qe;
	spf=pass (imf16.hostedemail.com: domain of georgi.djakov@oss.qualcomm.com designates 205.220.168.131 as permitted sender) smtp.mailfrom=georgi.djakov@oss.qualcomm.com;
	dmarc=pass (policy=none) header.from=oss.qualcomm.com
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAQ6U04029536
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=++VCXdWFxoB
	Ap9f3hekT58Pn9Okw+y5o+UyGVwtKxss=; b=KyMcx/AjB96GLQ2gavaeeaRYetR
	l01w7Kc48NPNJIyL6xl3TYNxDcTrxZl6GDxVtY5Z5knsCA0K2R0Zv1iDt5kq6AGI
	rVZSo0PnOxuleFdvMILmPbOio/p4qt1mFDAsPxK4sQzBTzbVwiMOsMV2gxXGCA4E
	oIQ9iNjuXxeQYlUtr0ozhpsN1svWvhgCIMHQ4GEyCFty480dZ1qKnpIrmHsLJEi/
	4qmTgXWnQ5sP65CPxfk9WMr/77RXllozDhxXOCU/psT8p+aij+iSo8H+xf19w2QC
	SaOLXN4WlgQvVBsXWB+/fwbnwyQZRYUcC9emgivFZ2wg8NlDF0DhChxBURQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09jfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:38:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso915593eec.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334683; x=1797939483; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
        b=Hy01z6Qer5Cqa6sMzvBYW4fBNY77+MTvBlDfkmQAPfKQgS6foWAZL4kINnLEzj6p9o
         0wVUsmSTxzNYsXEtsOkIPJEiwPqfvi7NVOqnksGwY0B5PjonL91qFDTU4Sf3byBXQVWC
         A85/tIyi9Cz3Pn6HH/mbEskdDrBxUVO9Rwhg4ZDowPWIUJzXB9x3l5ulIvpILEvCEOXb
         xG4TZ6AB4knBYuAzzKn1oBKqJ9BaXF1KMGVq4RZa+qiNWQJo5RowpwJa8snFMVy7+mTv
         vGSv1LR1B7e7J+JtQprQWH14J9TU223hVwvE6bcKDTvF/66abT+UkPchOhRzSvopKzKR
         pZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334683; x=1797939483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
        b=Y8LhRJPglLhg/5Ua64ajoQY/onoKYtWEBBcs7MKyS4u63CaCQpJIdYhwJBmbdzNBnp
         6Bz502/OLBGbGZaurocmFuvx02LR+wd1tMLe9LvM4CqPQCIhq3WfBquG7cgyh3FppmWO
         b7immE0lRDTdNSstG1OJ04RvxO72byI2iTjAPGW3hOiuQ9OVzw0zQazIPPHGwpGV3JxN
         rFZvioluc7k7hEaOQuWWgvypCNz8kFolN9pjTw3RFsqANmy6TyTY0xGJEyh96AvsBBBb
         Jh8SHZmDNycf26lSh5BoqZoSlzjBftV7pq+XdkF1R4DfWEJp3VXDZdb57O7+uDkzMfIU
         e7zA==
X-Forwarded-Encrypted: i=1; AL+hErFoWMx1tV01KoaKRn0AUGzsmkCMXKe/jaN4K89gQjVqKzArTMfLalVf972EYB0Pe4y/NkGErGOc1A==@kvack.org
X-Gm-Message-State: AB4q+uH1SFSUf0VxCo7WaX+8qWi0krkipraGgglvPAqHqc4JtYDblPPm
	ypLYLNVPTJVrvQUv1tCMJ+Yt6WqqZhLuznXKqNmImZ/0dm8hT7fQcrjb7HdblssmAqRSQnlvaWt
	5G26yA9oN5+w8JiB7s/878LEXUBKJ7oQle68+Q5aBZeiEGPg5PyAtng==
X-Gm-Gg: AZFdTZcPe2p6yjhPMrOPdvBGraNfmoMpHam/D8+OlOUo43UKRxXMBEatvMuuQVyAk4P
	Ko+q+C9qGi3eYfKzoY6wIaykhfkgyarb6Rq9ZgBtFmCUjbSvSO7KcE0ordMurySnYG/oX3kdY9P
	6mSraXBrgCb9T86IqbPl5jECIEa8T62Gi9usZeU702/jp+0Mi38NcZqu3leBv5QDq7pa6YpIpWV
	+d5OH/7OMOC0ExhwX8Sy8kbVGGWRBs8NFK/SCTWR0nxYIhlswi/32BwsF1rPo2KNBUxy8PCU4Ix
	I+QBeveT3vFPrBH0LWDquO1ra+Iu42Sy+LDMueTkUTbNNuG2ZW4OyFR0c32Sr9qOLCgITknRiJ1
	YPkjRrvdFG9X49AlnIuQIwnY5DxTEsYt0jLBm8OPp7rGxah3ZTQ8aUv7jLzNB+zxsLpw1iBZcx7
	9BqZCCwiLKcByhmo1Ipg1XQ3vZxZDLzA==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr2598547eec.29.1797334682870;
        Tue, 15 Dec 2026 03:38:02 -0800 (PST)
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr2598407eec.29.1797334682092;
        Tue, 15 Dec 2026 03:38:02 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:38:01 -0800 (PST)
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
Subject: [RFC PATCH 1/2] mm/migrate: allow migration target allocation to be capped at a zone
Date: Tue, 15 Dec 2026 03:37:56 -0800
Message-Id: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX7g3JkKf/EoaE
 X40iFRNyv/PHebil99gN+ABNQ67pNUFTAJfF6RNeFl4hRN8F2r0y3wOb0cwbNnOpS7JExggK7aM
 SugMvpG+7mrOGMxDgs5VlYWYU379RFlYHH/ElvLvppuq20L2w1LdsW2xlAPsjZ8grmye/XJZXSj
 tKOkfh/J82yuDqscI068PbbhTWyX+IRpsG7G3qiEFNnYoy9HrkEUE+oP/VeNTthSeDBnRNqcsSA
 PPy8T6szs0MeCuNJm72Dm6q5NOaISig+LAZwCOvia5NQn3DOo+Z40rbNCRABrDD4+6DKLIbO4oT
 /StLz798c1tO7wMDLY4mdTKqBWxOsiCCg3Y5UKzWqkaBYCWmlCgeS2fMLgwsUfDTQx3yHubnfbz
 qJ1+5egF4w9fUKSzsYHY2j1y2cNU0p8J73moK8h7B4ER6xqFwD/VcOLoNzES2Zp6n73wmoT9JWv
 BZw4Hbe38rrtdzlIGMg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21269b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=vRBaaH-dIJbioxX5n_oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXx6XXy77BC3gW
 wk/Om4dOklKfgMNsCDDteR6NogOiynUjO57g1kNUwbjQQfHKthVEqfIHVkgiPKTAnFjWtpCc6Xd
 Yw90xqKpWOu+FXKQsSexMRRQmPqG/Zc=
X-Proofpoint-ORIG-GUID: 6qb9JeFbzXrp8ND0j4QX_YLTD-G1H-Jp
X-Proofpoint-GUID: 6qb9JeFbzXrp8ND0j4QX_YLTD-G1H-Jp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2A790180004
X-Rspam-User:
X-Stat-Signature: 3rgwuo4b1hwxftqzrk7y1pbqq9qci4s5
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797334684-745702
X-HE-Meta: U2FsdGVkX1+N3ziu21LhY2D5blf5/tJMVoaPX7bZ//8slh5zhCmuyJmlcEjEWHAGxnc/VZe4qAfkrMk9S0/FWZC+UyT4dF3nowaNfPpbnjI2jQ5A3gJ3uJcS9wYqrTCh++mB3s+09wusr6cuC0cjFWhiaJLbJFI1o4gfV/lmMdwsGcTgI0D+yi6/QvV0f5ALL9AicvCcBUnvIPX9uF5HSi9A0YuIAJ6WSqEiT6WCEN1NtKN+WUBtb0L3Ta21DjjyOfq77M2VzTBC7+/zb/kalTTgu2Rc8n2aom4feax5tTHRizdoo7+KkcXazNY6ID3YS6kZWSn4ddXEYswsb2ypJ54HfwHUMHEPW6KFn774Stz7gcEHWcNROGQeoXnKh4QDMLO22YIHCgtfLpAlGhHA2EiXGbkovCPpJ88kboPdsTZupitBzTo+1El6oHSApF8AV4NjeymUmtanA4BgBt3SDZUGQIBA23QIADY43Un1OmyHKda55fxsNEmhIhLOY+0M7RTe8KyJrqobmztpulO4CP596G7m+77R7R3oTRUfcIRTdly4vMAzv0hUpto1F/Xuf0bMZvxL9LEoNeDsiNDHyxpJ+I4kGvRrXNkLD/JyQB5JDW1eWRPXwXEpSpPtm3fPFUXNkczRFWvNHUvnuVPEWfZOcmW44L11XQZc1AnfGJOgZM1UAlTSFLCXXEJBch3ruCy6qNEx1N8FObxXDEKqshg2Oo0zWk9svsDemNJRk+kJg8totkqcvvsKz+69OzZZaPq5JnVNXnUt0hNZQGcdCoMOlKvmoaAuTGjozh23rn4Bh+19S55Cdqw4bGZuAY5d+MdQZQaXF9bYnXb9Zh42OdbAs7kH+gHEVxQdxEMlxz7JozwCpfQZfLBqdeT89a2rr/sDjDEbSz18KyUDkoMyHzn1WPIwzrOVEG2F5KQ2yfkePT2HTXubp+EDj7Ck9axC9l7yUkk7MNd+8wqF8sp
 S463zfCd
 qDsI/cnIbenHY/Yr6YeA+VKV8pIgIDM9lZxtfFdUUN7lhklgLvWHsdL6MFA51o4freJcTF42DS9siOkixYft1IhU20R5edNaxE4CdUjHlU9kCIhQDDhm4B4YqsNGfFWZ9xh7tab8jA/c/eODsRuEhe0OCZMHG7M2801B4Zqyw+25bq2mWAvVfH7dQpJjnmwplpKKa1CYteuZOwBRmu1n6Oyzf33HZquDE123KhIxhz9Gc3vH1NU9Xs/DAvUIYSjXxjpR3DSdVXlRYojiNsBbxB5Xf+4MzmG5EMdJ7yi2hfhj+C0Xdz9jwMpRVXnkMVxgz0WNwFtMX8JbhFAtCPIBoYznTJG7odCMhi4YdM6vnmpu1L392r93evDRbGOMaoO2pLJPw0quL6j4L1CFJt0dgLTdfpa8S4i1jVEAraxH5A0mkNgkICOj6pXwh8hxWSS4UpDy2V2/fdcpSNREqjascfmXB8HHX3giZ/B455PwIcp1nw+qPrKVcrm5xq8xO0ImA9B260PCZqk/tGd0SeZ3YncPbG4T0i4FvONVENTOIxZVkZ2XIAj3igg9x0ZA8CTaEiKJsvfJGJiR1zdHzQOASp5Uxrhd7qWL37cDJzDWY11AJO2zge52ZVVQCTboHFSZYJrtSNeS8dKl94Xqb0riCYLdNv+M3FjlcAk8NCuYv53ed7vG08CXsXGe4mu0/w/4coQC2zgRYgo8svmntwN22mddAAVVO7XSs7uxH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Migration callers can already steer the destination node of a migration
via migration_target_control::nid, but not the destination zone: the zone
is derived solely from the gfp mask, which can only express the coarse
zone classes (DMA/DMA32/NORMAL/HIGHMEM/MOVABLE) and always prefers the
highest eligible zone. There is no way to say "migrate these folios, but
do not place the destinations above zone X of the target node".

This is needed for intra-node zone balancing, where pages must be moved
from an over-occupied zone into a specific sibling zone of the same node.
None of the existing node-granular mechanisms (demotion, DAMON node
migration, NUMA balancing) can express a zone target.

Add a zone_idx field to migration_target_control that specifies the
highest zone the destination folio may be allocated from. In
alloc_migration_target(), when a constraint is set, reselect the gfp zone
bits so that gfp_zone() yields the requested ceiling; the page allocator
then naturally falls back to lower zones if the ceiling zone cannot
satisfy the request. The field is a ceiling, not an exact target: there
is no zone floor in the allocator, so a full ceiling zone falls back
downward rather than failing.

Signed-off-by: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
---
 mm/damon/ops-common.c |  1 +
 mm/gup.c              |  1 +
 mm/internal.h         |  3 +++
 mm/memfd_luo.c        |  1 +
 mm/memory-failure.c   |  1 +
 mm/memory_hotplug.c   |  1 +
 mm/mempolicy.c        |  1 +
 mm/migrate.c          | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c       |  1 +
 mm/vmscan.c           |  1 +
 10 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..2b5026ae38e8 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -429,6 +429,7 @@ static unsigned int __damon_migrate_folio_list(
 		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
 			__GFP_NOMEMALLOC | GFP_NOWAIT | __GFP_THISNODE,
 		.nid = target_nid,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	if (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE)
diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a39..3dc4bd7d8509 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2482,6 +2482,7 @@ migrate_longterm_unpinnable_folios(struct list_head *movable_folio_list,
 			.nid = NUMA_NO_NODE,
 			.gfp_mask = GFP_USER | __GFP_NOWARN,
 			.reason = MR_LONGTERM_PIN,
+			.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 		};
 
 		if (migrate_pages(movable_folio_list, alloc_migration_target,
diff --git a/mm/internal.h b/mm/internal.h
index 23e4788b22e8..29b1376c5abf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1266,8 +1266,11 @@ struct migration_target_control {
 	nodemask_t *nmask;
 	gfp_t gfp_mask;
 	enum migrate_reason reason;
+	int zone_idx;
 };
 
+#define MTC_NO_ZONE_CONSTRAINT (-1)
+
 /*
  * mm/filemap.c
  */
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..7e688bb4f260 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -141,6 +141,7 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
 		.gfp_mask = GFP_USER | __GFP_NOWARN,
 		.reason = MR_LONGTERM_PIN,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 	LIST_HEAD(source);
 	bool isolated;
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..0e4fef9fb8ac 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2893,6 +2893,7 @@ static int soft_offline_in_use_page(struct page *page)
 		.nid = NUMA_NO_NODE,
 		.gfp_mask = GFP_USER | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 		.reason = MR_MEMORY_FAILURE,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	folio_lock(folio);
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index d5ed0f1350c3..a6f6c2a532fd 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1916,6 +1916,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			.nmask = &nmask,
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 			.reason = MR_MEMORY_HOTPLUG,
+			.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 		};
 		int ret;
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a247002148cd..846daf994038 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1373,6 +1373,7 @@ static long migrate_to_node(struct mm_struct *mm, int source, int dest,
 		.nid = dest,
 		.gfp_mask = GFP_HIGHUSER_MOVABLE | __GFP_THISNODE,
 		.reason = MR_SYSCALL,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	nodes_clear(nmask);
diff --git a/mm/migrate.c b/mm/migrate.c
index ba7732389a84..64f515bcc00c 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
 		gfp_mask |= GFP_TRANSHUGE;
 		order = folio_order(src);
 	}
-	zidx = folio_zonenum(src);
-	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
-		gfp_mask |= __GFP_HIGHMEM;
+
+	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
+		/*
+		 * The caller requested a specific destination zone ceiling.
+		 * Reselect the gfp zone bits so that gfp_zone() yields that
+		 * zone; the allocator still falls back to lower zones if the
+		 * ceiling zone is full.
+		 */
+		gfp_mask &= ~GFP_ZONEMASK;
+		if (mtc->zone_idx >= ZONE_MOVABLE)
+			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
+#ifdef CONFIG_HIGHMEM
+		else if (mtc->zone_idx == ZONE_HIGHMEM)
+			gfp_mask |= __GFP_HIGHMEM;
+#endif
+#ifdef CONFIG_ZONE_DMA32
+		else if (mtc->zone_idx == ZONE_DMA32)
+			gfp_mask |= __GFP_DMA32;
+#endif
+#ifdef CONFIG_ZONE_DMA
+		else if (mtc->zone_idx == ZONE_DMA)
+			gfp_mask |= __GFP_DMA;
+#endif
+		/* else: ZONE_NORMAL ceiling, no zone bits needed */
+	} else {
+		zidx = folio_zonenum(src);
+		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
+			gfp_mask |= __GFP_HIGHMEM;
+	}
 
 	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
 }
@@ -2362,6 +2388,7 @@ static int do_move_pages_to_node(struct list_head *pagelist, int node)
 		.nid = node,
 		.gfp_mask = GFP_HIGHUSER_MOVABLE | __GFP_THISNODE,
 		.reason = MR_SYSCALL,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	err = migrate_pages(pagelist, alloc_migration_target, NULL,
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c8478bbd41b7..3637d415ebb8 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7259,6 +7259,7 @@ static int __alloc_contig_migrate_range(struct compact_control *cc,
 		.nid = zone_to_nid(cc->zone),
 		.gfp_mask = cc->gfp_mask,
 		.reason = MR_CONTIG_RANGE,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	lru_cache_disable();
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 173d61dec5cc..e4199510f0e5 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1256,6 +1256,7 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
 			__GFP_NOMEMALLOC | GFP_NOWAIT,
 		.nmask = &allowed_mask,
 		.reason = MR_DEMOTION,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	if (list_empty(demote_folios))

