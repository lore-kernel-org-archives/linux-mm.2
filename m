Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33E83606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=afxtpb0p
Received: by kanga.kvack.org (Postfix)
	id 5AAF66B05B1; Fri, 11 Dec 2026 09:45:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 55C066B05B2; Fri, 11 Dec 2026 09:45:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44B5C6B05B6; Fri, 11 Dec 2026 09:45:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C9A396B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:45:26 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6A1C3A8812
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:26 +0000 (UTC)
X-FDA: 85531975452.13.D840785
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	by imf05.hostedemail.com (Postfix) with ESMTP id 761B310000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=afxtpb0p;
	spf=pass (imf05.hostedemail.com: domain of glider@google.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797000324;
	b=RNpbEl9ZIlE7owB4eIIlvs0HpuW0jRBXfq5DACrdVmMdF15b8P6I3X7d48EEiq6/M+YKB/
	DAaFVYhQUqhQ4gdv4hcJ+QqE9QiuT1dBKDlrFj3ILWmkNfR/ZEvfERYz6fZe0qgp2vnMa3
	8jzfGanUHUPGBw7eOOsYhS+JpB/2TIs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797000324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
	b=79wbj3WLvWajg5vcJDvDaBC7blW7SGSNCgpU2TEsh++YRC2FQgm8JX6AATYUxG/DGzJrVl
	iDgRkP4+FH16oDy8A1MFcTW6/xDpFnNIhrNKcTBPDovca++xESeUZGTYSYbtAS0VK7kHTP
	xjVJcYBMWglqcPFnlPhaXC1kq87NC0k=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=afxtpb0p;
	spf=pass (imf05.hostedemail.com: domain of glider@google.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=glider@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-18818daa3e7so335700c88.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:45:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000323; cv=none;
        d=google.com; s=arc-20260327;
        b=mZimTYHnv5OCYj63PH4p7qlx7ZduYata8nn9n7bILuJXbN66be9YPuWXQ2Rq2SUX+B
         +9reXG7mxl51ZdNoYuiqHXjhMRLChYzVpbXQ0iC9Ot/EK0mWE29A/dcTIyoaFxM2eEUe
         IfMaSs+gnU4xxPm8t92OIiC7PjJpO554QQAmAdx6sW1Ubb5nh8AZBJyMNh+L3LjwDkJg
         2uyKrHzop37xcS60NGMPSy/ypp8k9CimSzwmL1uwls1ZCQ8o58Hk+QLb/kwP/XRwO1jq
         hfXCZtD1TuqiurZTXcWcBiAI2M8gkUtZ8kwlvxFulBM7kBngelYaDlA3AcXR6rDVQcuI
         MLHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        fh=uJsS3z61JO+ZDppuzyX4xgEDyxxCwiZngrCL3FU9YdY=;
        b=hq3QBiFIb8AjL4/25qbDKLJOinRazMNGUo3wK5q5ZWU+7MkIaHpTqH2qllqderCyCH
         1Tl8KvSrJtcknlBJGB1+4dNfB8aAYKbJh97rB+wYSw7BPYJHbuxoHnLXgG0X1hDOq52a
         AF/CtmYIcyK8OEVUhtc9SfcPg2KRvLp0rcMvn+4WdHhD6sP4ogxOlG4ugPYiHsz3wDeB
         nJNyOOEeAWvwczyRVA8MovvcPbfbB5MVi5KwuAOyG0p1MT7ejDy4lusFGbELviFEIpjr
         rG7eEFzhAvHnPZxn3mJEnZsu6g0xxZ+ajATil+AWg+zbOJOFyZKjNNowa+zVbkliGYZD
         YlNw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797000323; x=1797605123; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=afxtpb0p3WDGjEWn8DmeVzvLNqVIbTugncxsJDAg/uJ4FO81ikmgopHimBdj94nT2h
         cSISV/jHFOqVrMWLRj/EttH/ZyqvZxADpC6hrlAvYuv6bPuRwgWAdzafERCRsTPrSwU9
         66+8UDnzh+xTioApRKW0Zrpmxe1exve6mvjzXFLNAODEHaQAYXkWSckVcZlzYP3a/4rJ
         Z8hKfAXFg61qpZpuFQHq/DMAMpulPK7DSgvaZ2nh21ft0GZ40Og0+My2YdcIr0jVRY4d
         Ay707W7myyFGqd+4KtDfxzn5Qt7Xe2VdnKbZEJ7lDTt17qA6KgNHMFFzelMo5q6cxda8
         IXLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000323; x=1797605123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=pgMI82w+0cn5Md7TJHsFWE9kZpZeldW4n0BwvCFkNtyqGYW1ZLN/JhZ6TWy6S09g7H
         k0KtPCZkxvC7wNWcqXqFvpQhkmIa/uz15V6w7TqIXnfKIoZ9cwo6a10sjnWEFcktr3D8
         fYesExjJSy1Bw18BBaPAs8oNVFRWJei0lrJD8gM+yGDHQDitz7segV9gnFL5cszMslnc
         Gs+SX5/TJ2a6agFp5YiOGahtc47eAkW+4e9/kdBLCJd459fOzCKhap/so0wDhCj1XWtj
         +njagCVphl/T2qpEXgeMwZmUrzSQbpMx4cUoXPVfG7QIPa09nMweDNDk8DshSn1B4h42
         XP9g==
X-Forwarded-Encrypted: i=1; AL+hErHQzr4YYCHk8RBoqEB8VsR9vTNoWG/Fx9HQTHB0Hlv9tGfV3d8QubP5qQAgBzvIhZEAv6pxZjFRJQ==@kvack.org
X-Gm-Message-State: APuU4Z+lew8hI277lhPscE4zKrgNJImf12dzQs6nyS/YCnShucAuWfLY
	DXKmOMtZBp6btmJVF+jOcVQ3VZahAXsTYJBhFXNw6wyx1BHPO0mZKsu4+1SPtOClcCktI/3qoLJ
	vLP0FrEF3S4+nONke7VD/PkKXOacrj8ZDkYMCjJlL
X-Gm-Gg: AZFdTZeYgZgBSCLur5EX/5eT5q8KSvlxDef5xkCbHSIpo1zctEfyU6bDuB4SLsg3i1j
	aGJ0t/C9iBWt3voelq1BT3jScVvgVOwI2l42Y1mBbogpLu6K8vdcvoUAJRHB9M7yQ8IffsdDVlv
	/vKACzHDjf52FE53FzPOkzDia1y+y68mLrCjNcDiYiysdx9IB75fPD27Z5orcsa+Ha+91INaU5B
	pzdy13Uf9HCX7pg+683cKO64NcXLQDY0L84GhC+pGzM+WUpV/cXbcS8t/yC0KcHF6ZU0nfeMsce
	7FgJI4Op496oTt65emsJO74hgOqLpYThqZElO4Z6HrhsPv9LdTj80CwErCAf6ySD5hJ5JWM9wow
	kJvwpItkzxBCDdDwjZd5zgAxyC72ZGjweMyXkjTtUzY5muSYyO+xqMJLhr/TMXLFWn4PWed5z5F
	eSKAhx77NXtz+Y
X-Received: by 2002:a05:7023:a56:20b0:1b6:1016:b3ed with SMTP id
 a92af1059eb24-1b618ea6e99mr1293967c88.14.1797000322106; Fri, 11 Dec 2026
 06:45:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-7-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-7-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 15:44:44 +0100
X-Gm-Features: Aa3M54r5DUi902uqgSx-IQUn7pQVpJzg-7JPqxIj8xN2p4cU0yn7Qxxtn4_pKns
Message-ID: <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
Subject: Re: [PATCH v3 6/7] mm/page_ext: inline unchecked page extension lookup
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 761B310000B
X-Rspam-User:
X-Stat-Signature: 6p9j8gdyxesufzs3xzhmrqjyk48hhq4h
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797000324-676673
X-HE-Meta: U2FsdGVkX18QhdC7PmgAHWJxweWmr0Gw5+TV7FYLn8uo+qfZBj7Ho3WFEXMWvxTVwpS2INHNp8Z1YjFhqrCct+bOdP7yOP7Vp8gU+Y1QaayMeb40yYhg+OY6Z7KVu8I/YMeViWahYwacNqb2kfYb2d/ngTB8O9iL2ILfWani4myBvdtvJaa5E5rpi7jZjcabAme24nHBgVmc7M687DAmkS6cg82iZWJyAuLZL4ghEIBKAayeCDLtB70ALj2+/NfgOXCUBIclzYCbeBs09pxjLq9ekX1Ep0x1D7dg9lH7EFke6FZlAXs0gGrMTv8Nz5+SAfP66BkecPOM0IuixBK9/qkCojXmp6napUZ0OnU5DsxJXTUa3IQb4YEKlt7x+sqbDpT2XTPJ9wS+LQhbD6Jcl7gGKkLEmtfo4OyCAJhvhwiHfczlPLvsSqSc/YyU8VCbm+MmI/4Zt2lIETlsICu2xgNwiSul5DwMnE6FI7zOHc/tBM3B6u/h9OBCay7i3ixXKy+VcpknaoSc4hh9zeNygFN/UNaKfHVEW0s9A6upGauFMAm+RDAYtkd9lxxXH5v8bJQkfFexNmQkcVeDeu4KNkveJQ07vJPfV2U5yzDCnx2JoW/GN4lgpWfU0fE3uGCk2cNCXYgegldLTA+VBZAZAP5u3t5ftjZL/ZagHBVG6f2WeQK3pGxQe5SkGUDlktoNhI8fDTVlFOPXs8ljX6AelaJ7+TMvjcTv31Id2AKyvdA6tKBVPRD1EzS/EA145TB5WO/3ksZz//uVZjuMWQ+EGcBzQb5Cy1DoU9XqxxCDzzHnwCOZeAN7+Bhme3ZLpYw/ojrIUXweN8LbrMHsFnN3brLxzSx78FgkIkIsbBD6H6XSQOwRDfMrTdRZYom/5PzIyJPR3aCS3Z10MXzbbgP/yNnovp2wUvEPvBcY+modbe29dJV3Lg3eDTUn0lZmc8dZuV+5hj+nsB4jiidhdlb
 dhbxi9zA
 wl+bNE2ICV3Y4+wT1mrWIfbfTTYxBiG3NV3Rvl+zxDk13BZrc8TkYq4k1ZIbWR45zY6eMO99RiLkU7LcKFsJMgv1Pf9vN/FH6p7z5CwiwCW13/R6gCN34mGC3ZR+9BEc4zXWDxZgyS8HFih8w95fKty50rLkgok4+7FNrLpC7KTCroYWc9hcsW/sb+4wRs6/9ksioMd+RLg4/DFbeDBFDhLWhFHZemVStah6+31MqdQaKkVjC3aawSb+DJBjyNf7MdEdAU2xqv939pwjGivRwHUL55bPdB1rKYlIkJmEhgKoX87b0KJf/ok8lC0eR/dCEy1OKP457GhPwTKn6BQKlzfjmagPhoEtjwM+TA6QQ19ojvMmM7y+jUpEpS+9jbtY3zLyYv2anM9ty1RuO0yja286pyvHQ1UiD4Bpyc8dypRs/NygPR/+YK2vJ9oVh6C6Y9PuBlyKkZ7Ik0JViKikMxEzLzGG36WrgPxP1Uwo4VmG15VaBkxCC38uWu5xhIP1n9NYEY2pjcDwzHS7qf6PZxvm+8E9Lw9b9dyTaA5PdCXExlH8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> The KMSAN runtime needs an unchecked page extension lookup that can be
> inlined into its uninstrumented compilation unit while page_ext.c remains
> instrumented.
>
> Provide an inline lookup for this use case while keeping the existing RCU
> checks for other callers.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>

> +static __always_inline struct page_ext *__page_ext_lookup(unsigned long =
pfn)

Can we document the preconditions for __page_ext_lookup() above?
(pfn must be valid, we must hold an RCU read-side lock or disable
preemption on !PREEMPT_RT)

Also, since this helper is only used by mm/page_ext.c and
mm/kmsan/shadow.c, would it make sense to keep it in mm/internal.h?
I have no strong preference.

> +{
> +       struct mem_section *section =3D __pfn_to_section(pfn);
> +       struct page_ext *page_ext =3D READ_ONCE(section->page_ext);
> +
> +       /*
> +        * The sanity checks the page allocator does upon freeing a page =
can
> +        * reach here before the page_ext arrays are allocated when feedi=
ng a
> +        * range of pages to the allocator for the first time during boot=
up or
> +        * memory hotplug.

Is the "before the page_ext arrays are allocated" part still valid?

