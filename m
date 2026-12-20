Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 922F6606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 23:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJBC0reB
Received: by kanga.kvack.org (Postfix)
	id 5DD8D6B05B0; Sun, 20 Dec 2026 18:48:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 564DA6B05B1; Sun, 20 Dec 2026 18:48:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42CAC6B05B2; Sun, 20 Dec 2026 18:48:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0F2686B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 18:48:37 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 606021A1254
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 23:48:36 +0000 (UTC)
X-FDA: 85566003432.03.D65F939
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7DDD9140006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 23:48:34 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eJBC0reB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.229.8 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797810514;
	b=cDSJDRFOeAPgeMgt43XA72DCrBL7eqQqm++A8rBruPMw89BCumKXhQgTvDu2zr+TkidS7B
	3K6NlJ03gpq8NUB4VmXlahUtBMpfQmEd/2/nyAZs/6DRbSpfSSuOGRhzkjE92XricJgRob
	+4xKSI02b0+mX61YtKfatcfMz7eUES0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797810514;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
	b=hJw/tz/lSuBXvvnibu6GDtO2PltzHK78CidRQlb4tPwcYEsTSKSknLTWhiV+BCBBE9XVRF
	x/I7N9MXIMp2oJ2rygBUlZHxjypvxiIHXyvVL1nc61v6PUaSlhA1btJPOg91PTc5dY4vnY
	MgURWwmpgvhF64MUEmGPZvKOYcO7+gY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eJBC0reB;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.229.8 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so2315437eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 15:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797810513; x=1798415313; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=eJBC0reB5NUmBWATk36eOWu2WSaGTVOqv+BpcToKXcZrRcPRNKMHVXbN6aKTNmFx3K
         YxIYUcLyHLBU0pkITu6uIM2aAanbICRnppcG7Su3ODJ0gXjtSW3Za30Sqa+q+5omBw7V
         2eQRWnE8aMAWpmzf5nQZe91gKFUuovHTrFJJz9c4aXTFzBllSU0fTRlfCXF/lM/fFiO+
         dFB126gBEyS5JETviWMX/Tw8Hh0ttCtzqloD+mqIdabg+5JDf2PX791UWCkwnUwZoYI9
         sVuH0wekdQpcpUYlGfDCHQ5ozRnJI4LQOc/ZcXC5Yxh4mFvAiU5n7hh6PsxXPnSekLjO
         CmLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810513; x=1798415313;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdoivqX0cNXuB41vSf5jYzE8weQX4uqGKOwQjQtn6qg=;
        b=jL1lMnU3q791LPp+k2HOrGboIzUrhP7mZRJ0+ZYLCsGTNvuhqZBgF1r/P6mATBiL9g
         +GvF+ngZK2dLnzto+TKomw6KHaJVQZbBUs8oIMJF+Y16BKfukt9H4qJvyq8JsaLpHz1S
         R1/vikePYCxkS1yk6a1li/eLOFlgldiND5Nu85DlOkjSBGQCPTevnChUVMnUcx5hG+Y3
         5oeeygM0R8Z3Zn8MdaJoda8c69B8yOJgdXbI0ufe4d3MNcS3c3FlZnPeOmnOsHoDxQH6
         jZcA4/FCjHY8t7WTHXnsbcqh5CDDfeYldOR2jELU8VNzIpLB7xZUxvjRMX3galH/+Eqb
         26SA==
X-Forwarded-Encrypted: i=1; AL+hErEauHDz0avoQoXKDmoAAPZIkCEN2Bo921S5yqCMr5bjIftQKZ339Le+hGS86yzsI9J6yZNbqdmF2A==@kvack.org
X-Gm-Message-State: AB4q+uEjKVeAt5CGFiV6KnmruBrnzW2co9bQVkntF4KIKOIq2XrCpXK3
	r9wqJBDxjsi8zMOmkabF/W48KEERz/rUfgP44cW6GSidrnA+wSghLsA7
X-Gm-Gg: AZFdTZdQVGaPDtP/MToOP912guaKCJ85A34lcwA2NkbZEs8cV7UhmxICVFCIU7vW72j
	bCZT66W/Fff7x62NcMA7ZC8hi9qRaVEpbAPZHRZB9ykdNan65PN9tskg78QAKDhJcJFQV4g/Obk
	U2AfyngBH3XQy94apwbo8K9WcBvLuMIfZZs6/SVxPVLilVC4nTTITMcJ2jheM1wI/jlDlQgpJYf
	2f8hBwZPq37aYjQUBCC/7Cwuc+uR6MkwZ6DLSwIOvJjli4Ai1qyZcgu7fwaLcPl3itsgPLnnLnW
	mNmGS0x8pO5GckgVn0rGHfHPxo5WxyhISracILuJ5/QyuzX88jb8lWRHk3fHKP6Nd2MSxi0EEdi
	8EQXdDUNuFKMtWBfW3oUPIl+HnM84nSm7m8JkCiZmpOVdcdA+LdUhkcIoYpUwbxv1QuFa4tKB3f
	zUteAxaqO3vFc1zxqBv4WDSTU1Lc4Gpd9WuKXNCF4VZ1FGd4X8/q7rmKw+lhiZb6cWfrjebtAiB
	eDjQL6mrUpfxpkxB2gicf+Ue0lKXGAKdXLz2c+yfCfRRdeY28PNsf20EbcocfSVzE6zLiV65eew
	tsQGFwSdLXFWBRNCD/9UU7uA68G9i2V85k3g07QpfAof//+WLn2e3+xX1T+PMhNcgAzmlBOTwsT
	HSKFRB6peOtXxO3e8b63iLuaPOZ7iW9f2A3c1ZRdtrrmC4qG/YalZX5MOSjLnjav5fZWpEXzeYp
	GjINVbrpD9
X-Received: by 2002:a05:701a:694a:20b0:1bb:8e57:ef0d with SMTP id a92af1059eb24-1c14dd4bd04mr5691280c88.8.1797810513135;
        Sun, 20 Dec 2026 15:48:33 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm21118593c88.8.2026.12.20.15.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:48:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 21 Dec 2026 10:47:13 +1100
Message-Id: <179781043307.43889.4209524417477288864.b4-reply@b4>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>, 
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
 <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
X-Mailer: b4 0.16.0
X-Stat-Signature: byj9htttaqwmb9gxd8ngctqcpmz3xutw
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7DDD9140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797810514-464975
X-HE-Meta: U2FsdGVkX1/9oeImXTVu0YHpYRufNspzV/J/38GSM6wqA26BeflcpYGWs8iJN1duPfFV4jKRZtECpfGluix71rZgxhILgsoYsZMWw0U5d2+XVtzyjyURyIJYxB6XwMt2zbxpXbyC6sNEp05VLk3vSjURmXe9wuB0yVUpAvYIkkaFDwN4dlJvYopiDINPW3C9/oRJnc2B2K3SwcDuAjxeRv8SUfdS5xNdtL9dqihj+vI5TQk2s6bXBq4hiwUFp2CzhDtAfZq+FZ0bDlAZwSKVLf6vav6xdOa1Mi9mg1UrDAvOJs3PBq/fDIf/lP1C/dreWxxfFcCi+V48lMj2EHmzhiRwlZftZDXIaAcHbhggq80sfvVUEV2iEB5/JbLZeLlJzIs/k6XJ8BP3GZVVan5V6+dkXlBUanUK8Tft7CqCYsjL8wtW1gLzf8426HNjih180IokrZ0n2BBZMUwAXiV5YTbr3NuQAT0rLoT1/RWeBXyk2Y/18tgfE+np6BH80f4+jsLPaICi/rF1aSAwnr4ldNOefjuvYF30TDu/mfVaHfurmiC3JWdKyEkFVYBOQ5nqfRGBjLIlPf6yUmfdA2ssSheYPGXsdSykeqlzxDZRX/z1SF5CBHzqq5pcGB8I+UULPvU1DFalq++hqAyH4+/HE0CEyhEhPEdV/VwhYNDRChsH3agNG8NwPOavLUKtjYytEZNTW8rxanrbIBiU7UoHiQqQlCrGA3r69caXfFlBfZWKcVYSGrbXHVX21TlGIzBnlb7s3AxaqWjMPBUcroVRgNvlLC2WwHhOG58cJNAYI8Wrx9X3B79fs1w4ATDRJH1L2rmnQ2QT0jc1VnZ1mXniIV8eyxIA/HzwU+vkxnAAjKGv0NaB+TKdRVfrgvy4tboQHBAv5Q+AapYirVzAtFb3pWS/bPiJ4hDWR3MCExqxWRcuvZvAEekV4yA28F9+lWxUfj2kkCsnaDCFiK/To+H
 aWCIgl/U
 cYngtSDNSM0b+YxsZHDQgqbrfaz7lxg3XHJ/nxvXpwvEXGTrovmEYgn6p7/JtoYvWrhW3TocNscpLJnxZnCfOy8JiLwq4K3q8PXGzNLqqMRGoR7R1eXiS1u9k1vMI4st3IERAoML+RTtklj6qvp6u8a67OQD7AZ93uvyLfaCS+Z5Aibqlr/f7pC2Pt3W75XESLSl2vkjn5hiHvD3TOyvdeyTK8lp9etQw5Eheqi8iutctgww4meg2bt3AfCFQQvxvJFvTq25nUcq8wvJY9xmLeneuKk4hbVn+psOX+SBni/bD45WiJiqkb9SeMW2KelSm8B2I6quHtyubP7k4GdutP8OqEhImgDGdY628AkAMFCOufKYGoWRRUFLcTWilIPaYdiFS+6EpKYQF67yalLrlSS5hh0ozi0RqEO4Ddi99Ru5rvpViEnP4n17I1dfLX+XrCfRghzJp0s2tHoTDcrODDrqgUdHSobrPSTXFA4svm5oHos/qYwBzzyFPxUM5Mw0nj6NuuouewOHOLhinWYGK8/15BFKkCtmY1xQ1wYUkMF4HdClmfpQEUjVS37wsnx957Rfg7nBbMVV2ggOanROVkVSeke0VpdV60L0OT773MHqewmLh+HDcjOJkSNrWu0JJ/dVY1CjiNycw8fkNlw4OjUKfHsMyCZ4I4seVNVzCIJ+twb5YYLqRhMbncZmVjgUMyFYpeqsE2McXQtBO6B5ip+ZZlNRSrcxi3i7tYj9uYeWbbYI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ridong,

On Sun, 20 Dec 2026 18:29:11 +0800 Ridong Chen wrote:

> Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
> look-around and the page table walker were added later by
> 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
> bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
> add Fixes tags for them as well?

Will do :)

Thanks,
Aveline Noir

