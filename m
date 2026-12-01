Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8776606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=gT5eLtQn
Received: by kanga.kvack.org (Postfix)
	id E44B06B061F; Tue,  1 Dec 2026 14:33:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF5396B0629; Tue,  1 Dec 2026 14:33:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE3356B0661; Tue,  1 Dec 2026 14:33:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D7C96B061F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:33:26 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EC79A80FE8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:33:25 +0000 (UTC)
X-FDA: 85496413170.22.CA93AE7
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	by imf06.hostedemail.com (Postfix) with ESMTP id 0C17218000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:33:23 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b=gT5eLtQn;
	dmarc=pass (policy=reject) header.from=soleen.com;
	spf=pass (imf06.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.217.47 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796153604;
	b=AtKzAh96neK8O+IKSi2qbkSTXkQLN0xS53pIrbjhl9f0zKh5gNzUodqVL54hlfTGqFyvxJ
	xs/HgdyLQLa8hDQkW2sRecnXJ1m5QcdG1PPLGIIeabKB+k+rVYAB0ak3X4vsp72zWuXmAe
	SRI3liCvYXzTekBT6jlDz+pxU8xpsWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796153604;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7mAQxNBsoNNp40Q9S8VE/V2iKl5YdCy46L/xUWOWalQ=;
	b=RgcJh0BRpL5n9R4hcHecH+VUwmjkMGBYronz0TWmxY1fQO52hmaGM8y9BKHC8TLr94/JvV
	1K3RmuwyhrNY/VtRiDLPEDd+qaAE2Hk+Eh4Cr8466Vu74+J7M3+G3KIWPD43ZJWtoQ77QQ
	QxY1Xw0nHFepcCRXkpiXbR5iFELdFUE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b=gT5eLtQn;
	dmarc=pass (policy=reject) header.from=soleen.com;
	spf=pass (imf06.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.217.47 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so6396205137.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796153603; x=1796758403; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7mAQxNBsoNNp40Q9S8VE/V2iKl5YdCy46L/xUWOWalQ=;
        b=gT5eLtQnkgg4Zh5bQ6C09EvJEGV/kPGAg25HGmah49nb8l7elYuy4KlDc2G8EApELQ
         7yNCoqX4IDpVsrRr8EESak6jisOfQrCen/oKUymZ+HviG8fbTJLL6pJhVV6zOtQqLRLZ
         oCk1kAgQAh6SXxUWz3znKqh6bhN1YVEmDnk57pS5Hap4Sc0ABlWyUd7AyGTyZZQHsOx3
         0avpuuA8117u3BP3aRfLDgTpH8718hHGDq4rGD3fXoujSpowbzsZjbwB1x30RMgvDvJi
         1TygheDzhjBzPvVniHxXOPM13a7bj16WIOvwgq5giScIW9BPjT9uzzbDggeDzVMyMUO3
         FiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153603; x=1796758403;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mAQxNBsoNNp40Q9S8VE/V2iKl5YdCy46L/xUWOWalQ=;
        b=lcgFhPKBBS9YppWT6FL9/au6zHFx97Erpknvr+HmokaNRA0yjyuPzzkH//LKPLU3OY
         bUbxsNh6U3Qg93YmG5fDYW3sSRP79hyOqEwzbwTWjUaaiy7qxku4iwbcTEK401uUHKtW
         h8FyHCKOLcyVk7bDxmPHpp7zYtHSDx01oBYRcl6evw8iCceMrnaeeF5SrJEu4+k1w1u9
         rMCc92vethOyEtLCaHHPmp0eCY77lchEDMWU5KfhYMGMD5vUZyVmjx/+DNqAuL7B2nOR
         rqNqMWr05F0DfGHMzHokDEUl2prvJkYpUMiEODZ4gQwzL51I5uRuQD6/yc8NGkHC0d25
         ITXg==
X-Gm-Message-State: APuU4Z91JNxt3ZRaT4xY2haOxJxrAlOTGaFUUcCx2K4Kiaaes7KxSeb0
	9KOOnW0r0oxnzjTa5dLmUWjdnBk5G0kv7AvQKfT/dcA+0vNbqCpawgMp000OyGp7A7g=
X-Gm-Gg: AZFdTZfhSnxT/nI1D/HHoqZrnqwhpX2pyVme2FUarms75qE0WTQSOjJKwXkzOYA4mJB
	4YRvNeL2kp3i58Oj+nTmmZ+QxqILoKIMAlOEb2esUeuZ1mup6TEgXJIdUAQoKb/+peGu8z8oB7e
	/sO2TAm2E4z14FY6KBq9tTYgvx+Xmm5L327oK7JN+uDepj14n0GMCEr5x4uH/qZEJbi1co+XFyT
	RhB8Zn9Z9Jm33oilA8KNJYeTB48uca8x+sX139m51d+BAkre2uQQK2EOY8kWPRQNv+NXYQLHrTi
	BkqxdvPrG9J2pCM8+xiGnr+BQHm5+KYxYFnDos3IiSr5+hFJyi3f8cEUckIefEvuGD4gJJHaTsm
	owrhrOa7RzmyX/omk3zxv3S6kb1iK+HVCLPJMFF6VpBtQbj5BrE+0MT8tT2Pd3q53WEPeWPvdbx
	5y4+MNp5fjAmgW5tcBmAoCF1jnvPu4VsbZOLfmzuH8ulazmlElYds/Gaa+luFXA1EHDi93ktfvn
	pMJ0lBTMoaVR+U/Nq5eaxb9wqHdQe4W6EYAWvom2+OA5f+771ycpJBMnkdXcodAKKBbF8KLEmQO
	0eV3MS7axkX1a40CGb/h4jIYdfD26nIbXdW0/jjRnYHjL0IgGMffaQP7q43n2kk0ANbOM7xL1kU
	3N5P6Jf1lAG/pT/kjcRdCHwKMCe8yF/C59ZP6sWhBmkmjH8syqn+B
X-Received: by 2002:a05:6102:f07:b0:7d0:6cf3:d8f3 with SMTP id ada2fe7eead31-7d739444d6cmr27844199137.18.1796153602738;
        Tue, 01 Dec 2026 11:33:22 -0800 (PST)
Received: from localhost (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d76b74sm39136320137.1.2026.12.01.11.33.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:33:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 14:33:20 -0500
Message-Id: <DN9NB8TKFX3K.32Q7JFRX69BHA@soleen.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
From: "Pasha Tatashin" <pasha.tatashin@soleen.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Alexander Graf" <graf@amazon.com>, "David
 Hildenbrand" <david@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Kairui Song" <kasong@tencent.com>,
 "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost"
 <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Michal Hocko" <mhocko@kernel.org>, "David Rientjes"
 <rientjes@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo"
 <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris Li"
 <chrisl@kernel.org>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Nhat Pham"
 <nphamcs@gmail.com>, "Youngjun Park" <youngjun.park@lge.com>, "Liam R.
 Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo"
 <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry Ahmed"
 <yosry@kernel.org>, "Muchun Song" <muchun.song@linux.dev>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>,
 "Jann Horn" <jannh@google.com>, "Rik van Riel" <riel@surriel.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
X-Stat-Signature: k9frnndpcx3a17gdw6nhyoghxceu966z
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 0C17218000E
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796153603-354139
X-HE-Meta: U2FsdGVkX1907v4E5dp8H16mCYIQJjqn2J269s43k/n7fp6SlyKkBEnO6PhnJdNZAZFQLOc6jMjBVnDpjIu+wBU2VKA0KXORg7fT3GYAy5y0gi9MebrECJ4jPMoJPg4lenEf+B5cJMF4cv9tApLp3YY8owtNM2xwvICAR6rBHV3a44OaQumGaE2uiOLhgfjgqBDxo7ZtX48TL1OS5Vt+ApVCNqVUyin3J3NXZHcMboMCCowRzKm6vgqkZof5K4hqY9fTaL4yuIl/mHN3VY0ANS/lcVLTXPNnh/NuSyIk6NF3tb5zxjiLAFoBI/DOKlrwMz6IHh4Q1oxH1dScj2J2OYACrNmT4+6ke6l5984eI84CpbMPK5OQwdSt+6NvBN+yWibotrkNxwra2RpWGy81FKjOG6Xk/gGuH262cQ0q8qJ6mSLoUIOhvRhZFQBL+KgkVxIsBMzhoj3CPP4wW/IwNFH7ANPrTy6XrjTkFEk/3oRE3oADOwTvF7no9dxEW8cEkFxm1Qr/MBcro+uuQFCXuacnJ+S7X7dXss20EYWKxhrkpxS2wB3L91vbhiFTbm2STFS4n6/jISM6ejK8kCQHprS/HXITO/NNJOeML8WALT9k4bmuP5dOArqK5gVp+Tr9jEbc2p/f+vloxA+yyqCE+CRJbgkwjIE9Es28jLSmtJo2y4aUqAKHCMrY9nBQVR1j+kD0nRn5NXunFfVUvmfuSMB+iAhFxpt4zSMnGTlpZvkKPxMm6w9C03F968YEs94N2Qyj/L8M+B9JFzjvS1B2lHt65YAOlt3tiwqPg0u6yACHKVibNUyxHcN89VodhR2ruOw3FPlnx5vB6BK71shqKAaCOKsGwQbJtv2pA5w2sGQ4Go/wGKpcdBwWQD3HUkp/OcxO+eI2pNiIQWAWwONBB74D/Y3fJEmR9BTj2irBR/arI9cJ1/CyAsQnW1u+gs3WHvnanRaFEZBdksLy4Sd
 2pWLNDPF
 wDQuW4gMzGFz9qHrtWtJBXYxbRKPcqhJ6NCTat/he994CVi+jI0c2nLZl9+SkKpDXuv3N93rNLxN5olAVflYmoQzYeLiNXWK45A0msftoPnDCloye58bF+C0N0oMWmiGSg/OTYCSKIJX5S9QMjrp4xao85mx7szeR2ItvSsaAI2SsIDqQJhNIrVQl4vTt2ksFLwMZxiz2P7+GuM8va8PN30dZeVr3GZ02EXlbsWYYoIM0gqFfoR9FOs1JtbnRmgT6hA9mAGTj5lF2RG1k7z4qQYF+4vn4AUvhkfrMUSp7RoT++WlfNEeReU/asO/Fm5s0pEcV1LUKsnHyPp7GWamtOLBXgNqndRz6qH/L1YtELCPNEHAXoQO4BqPvInBwd9egPcnceaV9ubG9fE+OPrAb9vO5Lap2z5KdqBK+lFYXrNzZ/IOFlJF5jUrqUQ2QbJgdg6mMKf0KSVjWrr+IVok2GBYQmL/7XhJNwfyNQkILcvvIg/JdOT2iz9LtXdMXXrFzpcqsh2O5GXmUDmXzX6tRwUp5vDt1zZxlc7j4Z75LXsUAT91m5LTXp6PxT6exhVizzuKzem+2vrwsqAALiuUHncchhER11ezUMMkgkZiBNDSTT4KoxzKJWUVAFifJ9KYFdJ971p1S+CDg/WoKiEkRcZJHzbk2X32vtkDH1HRV4o5oT2A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 1:58 PM EST, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.
>
> Therefore, this series removes maintainers and reviewers from mm entries =
in
> which they are no longer active, based upon on-list activity over the pas=
t
> year.
>
> Activity is measured as replies on linux-mm to other people's patches whi=
ch
> touch the files listed in each entry.
>
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over t=
he
> past year were considered.

So, we will have a data-driven removal process for the MAINTAINERS file.=20
Are we also going to have a data-driven process for adding people to it?

i.e., if someone contributes more than X% of reviews over the last 6=20
months, will they automatically be included as a reviewer?

>
> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
>
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
> Lorenzo Stoakes (ARM) (17):
>       MAINTAINERS: remove inactive per-cpu maintainers
>       MAINTAINERS: remove inactive memcg maintainer
>       MAINTAINERS: remove inactive memory failure reviewer
>       MAINTAINERS: remove inactive GUP reviewers
>       MAINTAINERS: remove inactive migration reviewers
>       MAINTAINERS: remove inactive MGLRU reviewers
>       MAINTAINERS: remove inactive swap reviewer
>       MAINTAINERS: remove inactive KSM reviewer
>       MAINTAINERS: remove inactive slab reviewers
>       MAINTAINERS: remove inactive zswap reviewer
>       MAINTAINERS: remove inactive KHO reviewer
>       MAINTAINERS: remove inactive THP reviewers
>       MAINTAINERS: remove inactive userfaultfd reviewer
>       MAINTAINERS: remove inactive VMA reviewers
>       MAINTAINERS: remove inactive mm core reviewer
>       MAINTAINERS: remove inactive mm misc reviewer
>       MAINTAINERS: remove inactive rmap reviewers
>
>  MAINTAINERS | 28 ----------------------------
>  1 file changed, 28 deletions(-)
> ---
> base-commit: 996888d33a3e7fb548a0d85e85b4a5cfed0c8ec9
> change-id: 20261201-cleanup-inactive-mm-maintainers-4950822d5d11
>
> Cheers,

--=20
Pasha


