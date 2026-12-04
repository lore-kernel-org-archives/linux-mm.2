Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB97C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqDir4Gq
Received: by kanga.kvack.org (Postfix)
	id DBC576B05B7; Fri,  4 Dec 2026 06:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D45FC6B05B8; Fri,  4 Dec 2026 06:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE6A56B05B9; Fri,  4 Dec 2026 06:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C0396B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:25:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D5B3A140308
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:25:23 +0000 (UTC)
X-FDA: 85506069726.17.C077F06
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf16.hostedemail.com (Postfix) with ESMTP id EADBF18000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:25:21 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eqDir4Gq;
	spf=pass (imf16.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796383522;
	b=BNVmKzRxnxO4599ULVDajvX9ehsNgy9zwzwGlGo7evzpds+n3d3AAvH7hI1VXR6slScsl4
	zVIFjK+lrTk10SB1VPNW4GWxXOFNzEgyK4Cmzd4kbJpIWMDjkM26LmqtRXpfUku6UxK+An
	z5NbfBxFfPUo0zg5ixKnRUvnKeHM9Xg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796383522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M1RMcdDVxTJgNAd3V4MccfdAXnKtuOYMzDItBrbNVUc=;
	b=FJdYjeEYiXOMtEjjzj3XybGsmwIoGBCcHwC+HJsGQUOnUVgkQXJU+ZWhdTmJA++b37L91j
	rswd/wcotTrIUPwPk3swQEk7AIMGIuCvolqlRWKkcobadsSbL5+m4QopgFCs8a0fMPjq8P
	r3Drz29ra9mVC+p7ZpYHf5x9RpIjpJk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eqDir4Gq;
	spf=pass (imf16.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso9061035e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383521; x=1796988321; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1RMcdDVxTJgNAd3V4MccfdAXnKtuOYMzDItBrbNVUc=;
        b=eqDir4GqaBsblRHBJ66ExLB1RhJ/fvdjYSz3LcR3qhpLQKO6DMBYkGYdHWUA1KwPq5
         ZtK4gaYNG9XLcta1PqfIrtmdd6oLS4WqcWYfpza6qPXc87DOn8ic6APk8EqJJEKRZe7c
         BS2s4Y8uIxFIFRMJ/++F/sF5l4pP+n4MPmSDX08g648ptzdLAOSsR3yym19HQA5Hrc9I
         FfcofVgzacOQHfE4Gw0VAEIeqAvHypI9rbrlp54GlBlLYyPCbDWM1u9JVw3c3i88Dsvt
         rlFy+VpEf/wFCL+9Uud5Bv/mdl/1jnDTDnqvSHTtiOf0SPDRKKHiAa1/3icSteSaKEvc
         ezLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383521; x=1796988321;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1RMcdDVxTJgNAd3V4MccfdAXnKtuOYMzDItBrbNVUc=;
        b=yA8OXhQIvxMv4nWLvwove4xmDfS6WpUR9QaXDUacF22Vne2E0A78mDnIoPuD90kyBq
         84ExKw4wwOxdmORDHerlyxdEMFWUbcwJCkcaZOh5PaRTygkeBAQPRQ3TrKKpcnyesH0d
         HViYsJQ1F3g7WjpItzkOi1qgyUevm7BNCosrPU6205WuVK8hcvE6Kg6C3j//3q5W3SYp
         6nAb23EiYgqViGP6aIypShw1gA86ejzoqXQ1alnp8w19XcBYM+zva/13v6ZH99+Qf8pB
         qD3FRRVID9LJUrCR7dwllFyedy6jfS3cNkAIC6hlQaItUTAOsYmu8v4ajPRbjotQ5pUH
         pRnw==
X-Gm-Message-State: APuU4Z+uTyaxMt27DTpNBKfUcvTH0+UjmxHYWKg+Dq24+k7gvVVY9pxt
	p0j/pbOO9cUG3W3QfQVH74S7bGthPT0Yg0pGxn+POq+gJZwvowotivl2
X-Gm-Gg: AZFdTZdkMKvNaKD1JZsWW7ILzSIvfjeApg9IBQ5BMqvn0SbWVazpsynnIH98hW82We7
	XXSay47mylfVlvqByTFQqJIX/rl5VSLcqVc+QVY1e3JrPD8ULcHREqb6UNnYUbSpzFViNFPzKoH
	ZlGww7ItCWfv2hfW5mSF9fC+HpXdLlqARpR+/9AKOvuEPJwysEtGy7CnDSv8yJo5Xsh8G/2ggom
	P+myb/YJxHR7U/T0ARyWVvcLLlyDTZVkYnCStzUyCqblobqPM6Wl1qT5YHZokGwFf/dS0Lul2oy
	BmriADmc4d9t7DSF0Bo+H04D9QCZQUeBOO+fzX/O6k7fvADxfq6f5AW1cQtZZPfXV5hog3SuCxy
	h/WjPdy2ekVAMCBZ/sstxas8kmpMnm7duipe9eAleMKL17MdeO0I7P7Ll/QtPyn9Hzoago3v9dE
	6dv3Ek0vykFIUNkCCwoBl3VUP93s4aAM4nz4U8W593ASBjagI2RnwWJu1SJHxYLWYKXi6akeF2M
	Yr+KJuEo/GJ7yf/LtXrXiZ8jEoNU1J5Lwn1Mp6toWanOrAYCwI7eQFmMkkKr19sY2lN/bo5Kukr
	t5BnULRDRYLCCF8y4D94h8t995tEE/0m0Ag93zVTz8TKjbCJhSncAek=
X-Received: by 2002:a05:600c:4514:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bbeb8bf3a0mr32560875e9.27.1796383520553;
        Fri, 04 Dec 2026 03:25:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm4738037f8f.28.2026.12.04.03.25.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:25:20 -0800 (PST)
Message-ID: <e47a9751-8950-4c0d-9eff-6de24d1a0b1e@gmail.com>
Date: Fri, 4 Dec 2026 12:25:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 23/35] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 956aihjnp4nnjgwd6d5kk547gg8nfj9g
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EADBF18000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796383521-868
X-HE-Meta: U2FsdGVkX1+hnH2eXFO+SyqXgNmixPCNCdPB4dQqzA3YcBcL3YNoQFlMBCNruL9bMbCZVktI3/iZolsn1p4hHjLhjQEcq2cdtq3Ix6TWQeFjEKDVRznJOsXdhh96x30UXhNK3rnxTjr1W30wpMKdWMWphX0SuAMGv+AvyIbEan4EwbW4MSikFTb7NpzX7j4KuqXPqhtLAAw0bNN4qnbrnUejAIsNUlhkJamLupWK2rvgmdAPNa5veHGOFUU0WqfZ+dOspLbr/lKQ15fWJQ0FoytcbmZ6Z3i8A4kQZrLpqLAtfIJGWELxs0ekQTRA/O4TO7fanJTo581KPnPkv+J4U0M98XFRqf0jrSihqkX+SFMNJvB9Zp4itDZMUxXAe3bPvNjHaYzliOMorkYFQOr6hm7XzGHJ7+DYmf907MX+NjJ8OoI+R7dxr55Pa75oSS8u+tdTfPoAYJ9xt1iMrdXgsRDif1VPHTQmeeXA9VBGlvz6UMR1hFWgslBIhTl0NMokGmrgA6TimXrxwNbsqDEPpQuTSGD0ND+HWOX8L3LOtCT3r/yazyV4qVFgFUNQeNlR1XGEm4drtCd+282z2scjC5vfedfyTDM7CDRzE9E6WELEVQa9AgQxNrC7UBhv1eFn4SKz9hS9c3qQQgoDHVQ4cd8V3TpqfppA0XB9tKF6FFK3VBhJO1oCyKhBJFKImRoNNgr/CDCDljmFu+VAto20e9l7g9gpfRI7rE/2Cz7izBnKVSn3m4AkFQDRnwIX5vFnDykWKUWrZVctWKblQ6fa9UblfMhNJ0c+WaZKGrdo+vch/Vuvzp4Ky2meIeLSgwHR1Jv7sIxPQUKeC+Y6Gp9RhI2RqtBaJpqu6eaFPj9vHRSyHfa/VO+wrhWkJupHyrI5OFs3jsRu2ZJfLS152bYVgRkV++MSN2BPiBCWuCEps4wykaz53Djt6h7EpBbqVlhsQXxX6UdTNtV1erN+If8
 76LZ2Ao4
 Ft0+130YuYJdEQmLW/bZFon99ajgtnPyh9ay/o3Z5L67afIzyYnj4TWBPs6/7u9KcHPxfrWOFf3uXbq/3sjZBwe8PVoF07g0TdOOmg4yjbuKMLEXbD+Hg6dug+WNDlMM9yhrGYjGHJOkGp9JycHnYVYyL7qYURMnCFk5sqc7S+dviDh1SVZsG/1vPeF+GsycKkIyk4NDU9o54XJyYQDw7J0wcR/vWE3fdf128Ios+2VEPLEv7gT3rcj775CQG0ZIz+fKipCHdBoJM327w7uPztulZrCEc7Z1BAboOEljSCdCJeN3wGAF9rE7n4PDotKFZ0ccccDsNs8HwaHw5q6Ys/xIIRWg99rL6CKE3cb75ikh/e8ShpTxFeycDc5IjzNmh1GHzNxmvtFlbfzxLPe9lPQz841iTbHLYQ/p9qBG2HHOeVSjvKG6kLd5GuTX0bWg1w/2dPn3NN4jjX/bfLGEA/iSVGplodsdjM+HsNIT2/YX6//C7J1ToXtgWWATr0nLrvGUTAFOqxhKt5Y4ZKUIH33NFNzqNzGkS5MWFrP8VVcmVfu7Dm8sTXUxMM2nlHgcISch8AX+D8K6Su/sfUhKslEr5nlaIbfwy5vqgHHMEsfEQj7I4a+svI4xgO7pE2GYVP2mbdZ0yxvS67Kk/ZLVrBqC3jMmqsoWBXuRYEVZynC6EmRq1Gh/FgeylcqxwK7evzISr4q18Sy2FF11WYChFjpQrpgNm80kfvbM+tkwHFAZrH53OljM/xfGWmfdsHTQjDQ4hrwnHfgc6YRkz2sTZoYI3p4xZh7QdLT6Sskm15xv+r7mtnrgR2pkrN+pO/l7nEVDP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When UFFDIO_COPY places a new folio into a MAP_SHARED hugetlb mapping,
> hugetlb_mfill_atomic_pte() checks EOF under
> filemap_invalidate_lock_shared() and holds it until the folio is mapped,
> such that a concurrent truncation either unmaps the new folio, or we see
> the new i_size. For other file-backed mappings, mfill_file_over_size()
> checks EOF for all userfaultfd operations.
> 
> However, we don't check EOF for UFFDIO_COPY into MAP_PRIVATE mappings,
> where the new folio does not go into the page cache, and we don't check
> it for UFFDIO_POISON at all.
> 
> Consequently, both can install an anonymous folio or a poison marker
> beyond EOF, even without racing with truncation. Accessing that range
> then maps the stale folio or reports memory poison instead of raising
> SIGBUS, and once the file is extended again, the stale folio or poison
> marker remains instead of a fresh folio getting faulted in.
> 
> Reproduced by truncating a file and using UFFDIO_COPY in a private
> mapping or UFFDIO_POISON on the truncated range: both succeed, and after
> extending the file again, accessing the page returns the copied data or
> raises SIGBUS. Further, artificially delaying hugetlb_mfill_atomic_pte()
> before allocating the folio, while another thread truncates the file,
> leaves the page beyond EOF mapped.
> 
> Let's fix it by checking EOF under the invalidate lock for all
> UFFDIO_COPY and UFFDIO_POISON, and holding it until we installed the PTE.
> UFFDIO_CONTINUE maps an existing page cache folio under the fault
> mutex, which serializes against its removal on truncation.
> 
> This has low urgency, as it requires UFFDIO_COPY into a private mapping
> or UFFDIO_POISON beyond EOF. No need to CC stable.
> 
> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
> Fixes: 8a13897fb0da ("mm: userfaultfd: support UFFDIO_POISON for hugetlbfs")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

