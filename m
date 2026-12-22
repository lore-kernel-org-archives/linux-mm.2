Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2307D606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FoV05Daw
Received: by kanga.kvack.org (Postfix)
	id C3CAB6B05B1; Tue, 22 Dec 2026 11:39:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C14426B05B3; Tue, 22 Dec 2026 11:39:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B298E6B05B4; Tue, 22 Dec 2026 11:39:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 891D86B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:39:22 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F27381C315B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:39:21 +0000 (UTC)
X-FDA: 85572179322.19.8F1538D
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0031D20014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:39:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FoV05Daw;
	spf=pass (imf31.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797957560;
	b=R2RDkrdy1Ae5mHlXaQjKuH8Fbf5ZlQMq/vmNWxYqnA68PY5qPIBWkCJWxaqLpSx0Ieb9wc
	eyeAHlDsnuOGr2kwtj5zvPzD9VeuignzIhM6k7zQnP/+wmghGVEZJf3Ds07RV0rmOheIdV
	Xxqyl8snBobdv9kSfTQbw5a2mU7cz/0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797957560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
	b=UL6jDgzDITSamUBr0E9zKNmggC3Wc+uh8otghQnXTt6SlADHbihZStA8RxBHL09ZF/M/ht
	MZwb+w0tQvoEsJyDRmhGLn2Wru5ooiC8geH62kYAMU45FR0weiAf3AAJEUtgJAZZiNF9je
	KwXFx1dn9oR8xKhzJvHtbgUOyX00TCg=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FoV05Daw;
	spf=pass (imf31.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560856a6db0so370411cf.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:39:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797957559; cv=none;
        d=google.com; s=arc-20260327;
        b=gz86fBJzmbqnJ1b3dCG/ebeQnBvOS0gmq8AYRLYNXP6FiGnxplrCSHnwDY4RRA0fVj
         /MOC55VHmzleD9tf8DHS4vlGs/cMJ6zkCN5SYL66viOR3veI9R0t5BY/+Usebmbw62xc
         6PrHQkkpts7VNaTV0ubOW+Jki0t0V9lRLiqSRjezqZrE/ipARwodQlVR1ZyVcnrC9cMk
         dYzLL9jV27dwAz7I5ABnldptbx72Pm8RhhDwzVVv32U46VnTv/QanYGpmSGfOAVlfpGu
         i67S9eT+tNX66jZsT+8JUs+EzgBhMnq5AixQhjoOMZ5TkRzITJ6d4M7tTJYnHpQzLks5
         wlUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        fh=Q242kTg0VSg1avvPIiIr0HVjsBYufDidZtrpiBLyi4o=;
        b=OuJvOcteGOM2tmXV1b7nHxzacRIHpkNWAvnYpirnmJ6UVTYz4R880T2AifbExlxWbk
         knyu60n+6GQzQr7RBLOgCAZ5gbp1TWYBmAjh8SGUsugEiK406FlI5aMW1M7uPscdY0wU
         krtP3UfM5SaHcpl41r0u0pisUQKvHCp2R4QEykoPJpI6wJ284LFUpHvKl+oERnd8bkIW
         T32W1Pq1WgvhG+Y/g3lbOIVleXubBJM/0ZJIdIekSWSNu/ZGuy8IiHfKn4vLsUrtZMQ3
         DjmdcrDIyLwWgC9MGEckRgY4P2CP43EwMsJyDfTXo0tpTLULZ4UF2oZMZ5/Anxp4yWwl
         nRJg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797957559; x=1798562359; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=FoV05Dawbx9Il6qDBxPFnNuAaovxEkz9WQsFrq9qd4x9Wg1vaweGUeRU8CwMovB+a8
         pZ/GPAhEZm3N61JtxdjceOlXh9zTWDuzcAlULvgMg/xcwcbVEns2ynZTEznKuD8StqiU
         wUzJq8w0z5MKOnkZ69ZIQWw/WaaCzshBAqIwkYcHXqvHs0FHS9PQHu+WFcQVGAisvDTr
         PqIPXsr4+JCiMlf1/8LWKNZg6sudd67yi9kcKcFxtJc2u1l+2tDRvlmIYD+omiOvTFaM
         sH9Xzn1jvlHk7223OxTxAT4RY7lMwTr9HWUZ7UEboQM+grPGF4oVwXN1OoqZT0mapH+q
         znYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957559; x=1798562359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdpJBCKbhE5n6lMVG8/Uta1Kme/MVE1lEA/n9PqdAW0=;
        b=lyFDVQuFGifksu1Mxe4T5QKkQWqmgwmjcEKQI3jU29KcR6ffupZRUCNkf9UhnkgW+l
         6zaMKRzZvZ5vtIBe3rTEFr3QU8Btoy5OpC222lgxfY+9DjZ6stjm4400XHh0MbGrzh+Q
         cF1rwGhImxI+HrOFM48sOr8QqH+VnoxZl6S4p5Co+YZ6egFuUCKOG7Hz7/S22+EPD8d4
         MGQogYxuuk2a3qlhCH3Dv3y3tzYRScucpwiypC2oZ7haPSb49YjTkv95WE0brPM9Fy5A
         gB5jbaKtXqIHEJgSxY456iaOSG+0p+d9EuuvpUj8st3VO0MRZB71KlIv+3GvF4A4vkqg
         +jgA==
X-Forwarded-Encrypted: i=1; AL+hErENMI5qFFPgA3J2zbIwBzv0Y9HHY+DPjZH20g5V+q6Vw7TCsPE4Yw8J3MYniXf/WBD1nz0yb2CjAA==@kvack.org
X-Gm-Message-State: AB4q+uHRRBKkDL2o4W1GYtAZur7NDwDNCflHJzRzHnR1zj5quVA04OFO
	Gb0TVK1+6jJZb7FZ0eMS0m32rVPY1dYE7qL51GZXOP/R1by16ovqvXjjIA3skFgD6eWJh1CS/9z
	iWOmOrKmooKlpxyICfUy7sLLctpqB0vvf7I0tGZhY
X-Gm-Gg: AZFdTZemgGVbuqTnsDdxBm8bo5Sb3Yf4cHpRvEW+F2ujdczEweIjYOnwzXRS0aH94Uy
	RqN15kNBdL48IuXx9FZijP7Lo0/DH76Uk1OfujcV/OGLwrQGvmUx+5i6SbUOfiYF8ez/BX7CjVg
	W7j+NHjZ3iFpGxwqehYYfAngLB4XhEDTEGAHNP/CTpSCyxStz9H6Q2i1sUbtwjgVIMOu65FlAxw
	B6oi8APUgDB7N+0qJt74MD4BOLlLWmPCPExJkD4x5CvMxOpbuOdS9I81yrLLCngCrB1fVFqUOfz
	LGLhW2ihpdpZpyGFIDFszzSD1EeOSV7mk2rTy/uYbsMJmXB9QxnoPLd+kRHatnWmqEzWQde7ZHv
	ZRvcgQh0BQ5ykswF68OfPFJUgdr5qNAcfyj6aZjSL7TbH4VgZkueZJ0ppcwq8rjLHxLSHI2NZ6g
	/vfiQrErFKPH/wd/qXcDtnOogIzoVoawhlKckOVvPwhLp3aSKo
X-Received: by 2002:a05:622a:4d92:b0:560:776f:d7d0 with SMTP id
 d75a77b69052e-5608e4a4b8fmr9279171cf.15.1797957558342; Tue, 22 Dec 2026
 08:39:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org> <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
In-Reply-To: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 08:39:07 -0800
X-Gm-Features: Aa3M54rItTDv9k3JIBCtcTnokOzOc7nEk9SQtyM3nRI-8lFTpNKwin1EeV4MaoI
Message-ID: <CAJuCfpHMPg7Uga5tmJQTfHkGVVCH7-K0GhcE3g6NFh-7WY8i6A@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0031D20014
X-Rspam-User:
X-Stat-Signature: pb94n5313mpdzbkfrnmcgn57t49u3c5w
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797957559-898252
X-HE-Meta: U2FsdGVkX18Axhtz+ESZj1N0HhdRTuEMCdLE1qafiVUMM72XRIMqHpK/p11Ph4LqadA94mPrhzTkMRWXuXDs5tVKlXRawV1oSvLjwil70YKhM/lw2aSxhljEwEWLjQFpOfqnBdxkJXFTIqahtjLOx8hkFXZVXwDkjGeba4rHtCTP9Mn/f+Xl8yA/A4AiPoM1KePsic5TLZd3z0dkBVs3bjtpOhh+hCZD2WmU5X+vCVrZYhG1OiHxEzsAtTWOLo5qK0ldah/LevZkxi8ukfXqB9xUJnYloDzxqcNcqqRsfLzwrjod8ZGIIcTtccWoBpvSWY0HtOTGv5W+lB7LdLgmPC3xTxka55MG5xoO0TX3XFZFxlxBOl/kG8F0qYqj0yvZSq8EUMnUdVWQPj/QD8aDVovqtisiWm5KYsCOojuSYUQqnlqztJspATIFEpxfu0nOD+PpWCGdNbGTt05g7aYBxhCitiuvzpiT/gLtgH+PK8k6fiKeSeREOqpwradnUTI1qxRvTt9rQRNFm5VW+7z0YrdN4wU4DzNqvkihteRbDPpxEo3Kw6NpvdY6ERgALsy1qYkv+itIZcSJJukZgd9417gG64vyA4jTX77qX5s/snrm52Ri9ow4XnFxzfdhGXyB5aZbkAN9AG7itAKq7XPXMVCTkvX9Dt8h/LGwGeMVhNbQabM3X8TOHALCq9OmwZOVCBBSFIF2bvEBANtooKzlPx0XaKm2MIgloRkIl/1I/DGL03Y2qIVSqMp7i5oNp//s/T0Mo5IaSnEKoFWJSj/fJltKCivi0ijigRvf0B1lhbN/4iJX0sbbdWkyLjCVRCkalkjz1d27rXWyITKqFkrxQtF8DdY+S0nB/R65JOTAKUEtGVEiAcTN8rXkrI62Pe4dNvSscyPaZhnTS5wW6nrXtOiYQSnCBLwCKiwl4B0iuhGNU6UB+zY6FcXfgwb2rY6A8rRe6xaxj9NgQxZB8PU
 lE4zk7ga
 PswqvQtG+ql4/jBZ/ogCKWEC/uqdnBFwMjVl3JFWxujIE/FzTwHiosBTm+RRXJuuJ50nRU1A5UfmVl7ijBTPAao8trWPzqF94qsS6aTQj1WBykuLp0wn9ICOT1f0/3z6X1jUBf8EO9HrTLd1HT98jIgt5JZ7UaLdEb5jp6aQpRQK3lnjfhoQAxCb2MTB/ZGM9vTF88rw+v8n2lpf6J3ttJuhYMdUmlDmx07a2ILhZxezlnuMPnIhlyN7PCZudvsO66kc/N7dy2lu93Ws91M/7qxyyKvsEZmk1NHoYlY8LzQe8F1RXNo8AxLI3cCE4QuCID1Jz8w/YmkKlyu3KIT7w4GbTWgqW0jVOfIdKdNKRmWzuXBUpD3ZpEZRX5fdjEbUFm914qtERuaWNnu4tgKtC+MvVbqpiaSMLpKdSMN+7dTJf7Q06tAqh6T2C0fYdyNqMaaRyFUHa79V1FXDJVNd2Lu/KS+ijhhT3/Y1jLPOqUUiThNi7g6lzsr1gOmHzmazccY1rDZF7Zd1vSTfUqm1nJ62q9+5R3NPNzDJcSjdE580lA0GBFj4ScKZqUiOxPM0dDUNKgnuOtOtXkj8tPdAgC6zWX+VwWk+BtpszHJBSPWMhWP3AcECzmUqWUj+04SL05y8G
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 9:11=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
> >
> > When mapping a THP through a PMD, we must deposit the page table before
> > setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> > handler relies on that, as it will use the deposited page table once it
> > walks the PMD. Note that ppc64 has proper memory barriers in place to
> > make this work correctly.
> >
> > However, move_pages_huge_pmd() sets the destination PMD before
> > depositing the page table. Consequently, a concurrent hash fault can
> > dereference a NULL page table. An unprivileged user can trigger this
> > through UFFDIO_MOVE.
>
> It would be nice to include the oops message here, if available.
> Perhaps Gregory has one? Either way, it's not essential.
>
> >
> > Let's fix it by depositing the page table before setting the destinatio=
n
> > PMD, like move_huge_pmd() does.
> >
> > This has medium urgency: it can crash the kernel, but only on ppc64 wit=
h
> > the hash MMU and 64K pages.
> >
> > Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
>
> Thanks for the fix!
>
> Reviewed-by: Barry Song <baohua@kernel.org>

Thanks for the fix, David!

Reviewed-by: Suren Baghdasaryan <surenb@google.com>

