Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62DEA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=niCR8xBx
Received: by kanga.kvack.org (Postfix)
	id 4246A6B05E8; Wed,  2 Dec 2026 09:36:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D5216B05F0; Wed,  2 Dec 2026 09:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2765D6B064A; Wed,  2 Dec 2026 09:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F251A6B05E8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:57 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 70CCD1C0F87
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:57 +0000 (UTC)
X-FDA: 85499294874.12.D1F109A
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf22.hostedemail.com (Postfix) with ESMTP id 69293C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=brainfault.org header.s=google header.b=niCR8xBx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=none;
	spf=none (imf22.hostedemail.com: domain of anup@brainfault.org has no SPF policy when checking 209.85.128.52) smtp.mailfrom=anup@brainfault.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796222215;
	b=u01DUbLm7n8y3ybk4qvHI78WzER0/Mz2SJaKfkEqHXV9iy4zGXKInSk2w8peb+6AIXOIdy
	3e3mHJyh832phm6gVuSEdXL0wJFUL36rpGiYIfUw82KXI6vS+i2BISJ8VmG/HPprY5uCSg
	3R8Q2u/cw/MGXnSwpNbFY/cGqy2orTs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=mdMa4mkdZTjQt0boeyqHwRRcft5eD0ZlCUCLa1KskRM7RpvftwMekQ4aPXtq/xdUcVP+J5
	6fSswJ6cySnhyYWOPzkKWlTJFXii6sN0UijTngBQHOoGKCCfrZzT78hLB8l4NHxCap8hjI
	jRrQptXJwE2L69igqUENW1ihM4Xpe8w=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=brainfault.org header.s=google header.b=niCR8xBx;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=none;
	spf=none (imf22.hostedemail.com: domain of anup@brainfault.org has no SPF policy when checking 209.85.128.52) smtp.mailfrom=anup@brainfault.org
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso69538805e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=hX80GpAgf3dBiDWWLDXCj8/RGpbRVG9Dow3lkh0mEg07JZWwhihl5YcWMTTuiTxBLe
         OIw80R5/FYTZaZyR47TQOXTStzY37hjwTdufrYDdwxAJQ2OzfeZD6ItN8LeD1CiR6mXc
         g/SUWv4Zf5FWSyvPGpW8YdcMsH+ttfnPrubyctJnNz8FOanss56DbwDuHIMTZbv/RbeV
         xIcWsULPgxfT0bZoIf3NJjfWcfJghC49exkVq00Jx8yBZ2wZn9OApHATKVHyXXkB2Swy
         Zl2C0f9udp98AUE1GqwI/njGfUIJOJlg7WvkMAvmk7d8OyqjRlHida/1W0vtFCOvmtYU
         cBTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=SEGKBM4EOC5jXLCk0O3FIzRmTndlPI2/fQCkH93e1gM=;
        b=pqCih+6t96RcKuuIK4Vv9kzp4xGpQEE1xwWa2CuAQXUP8+mBXjqfuMjqKziJXwpxe2
         laoUaJZYqBNJvMveukbyFeijP9eLr6kbD2U8e80oNJcQ/wWf48jxWmxk45l22a45f6o+
         jztIFaQX0IbU5NtRs1QRbpqUGKXoEi6rPSpTiKuLZn6utFHwiGSsZAl0GSODhi1GDKLP
         gnD94HSk69+868LsoLw8eMhdVsL/f7Ge+lGIO0iJzK3ITAvq+SRARCnzpqEec3ltiAF1
         ozGcLnFvoeR2MVvxXqgUZJ296gm0zFfwTNoJe6NMLWn95pmysSGclZ1ZaJditZOR3dPZ
         seiA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=niCR8xBxwKj8oowd5savbwOCyXSi/PK6de4WqPlA3JJeT+WReBAGh6erLjf5oiURx7
         T/W4rTyLDTVDcl/8++BgYxG5naN+W30Eqb51ccF1oZbTwsi+ipAZ1gY18sxBxflB09qs
         GroWURn26BQSCbOF+/Zfo7DG71uRT+PEdMo+s3TBcHQ52BSS2CDsCT33mPN/909O8U5Y
         45RcgqsFcR0et9rXPMFwJlvnvE514CVeN09hEHiAA3pl+uKKhpurcgsSlgV45NoC2Xs+
         1jI45xDBAebGuF60vJF5nxYFj2Vn2cZiMX1+e72S/W6mL6GHzd3Cz+qCF4vf9tgdzDmR
         OtJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=rVVNnyD89F/8T9Jo6y7mRU2e3kccas82fvsiF7E4ItDIx80oDpU0ZVKl24bl5oe40R
         tcoTGnPQbXndIjRayCyZ5tPx1VPg7A1ZRKvgFp3HHahmasS8r0Jo2US6tR4pNXSxDAvX
         deU+tCdNf5lr+p+bNIt58JFBRgWdbKWSr+OIrW2m9GsjRUn+kaelzjI4nqOdvJN1G4/L
         qJEPVrMjqdTR6awvVsylKXRlmkeycLVsb0ol3VmRwUNvOv+gNCbRXvAqY+wUb6RCjUU1
         JYDaqLikueuRK6cDdeU2rEzSfOuAdHBwWQ/rdSBAu0j/KZ+T5wPfPKgn1bISHirOvOkv
         LWOA==
X-Forwarded-Encrypted: i=1; AL+hErGeDNRRqQlxO+7NRA9ogqytcFb4hKuilSoSNZX0tqfWenYHtbcML55cwvWAxAc9Oq/TJxwO7nG/4g==@kvack.org
X-Gm-Message-State: APuU4Z9t7DbofJkzPVqXd6ClxwsuebAFL87GUnPrtO+4ahTTMmm606/4
	qHyfcPQlGQUu51Juh5aL+DbyYmOvK14kVaefM+Hp7LqT/v1X351JmMgHVlivlp20nLgl62BArP+
	eiKQIhO6qmhwacG0t3CVk0sfNSpa6yDRJxe63xXkrmA==
X-Gm-Gg: AZFdTZc6REXerqLhkHqNsXmVMsrNeLBWzxkbhM+vALoeWJq+yN0ndWBXo4L7SUbep8+
	v/ZGz1KuebtpKFJdW/dbhbv2C00kcihivveonhDBmYfN6I4n+g03xXsDc3rpOWOZ7NeLEAFiyu0
	R9e2mhgUogGxfSFTcsUgRP5LtJnZ6GzvHFYZuFR95mzaYHjf/JrfyNcmlhbkkK4HHYBDJiUAvgu
	2meMIXCnvKx8Vnvrbqn3fX19TB1QvZOuWJiu/nQlTHORFAEyKkFkPmYdNkLI0mIC9Hprs9qB00K
	GbfXKuxb0AvzEIyAi4Lt7FKQ9cDRjTIShpdHSpOzd+O5M49LqVXDJ3QMfZOseE490AmGG2Zv3bq
	vNvPZhWyomuGSBEClek2lSNV66IQrpeQF/8H61CFU+ZHdfzmIhKvKxpx7v2mG1WGuHi0/surNfv
	6P3DS2/fCX4Hsy2ujmcwJ9Bsj8IxCuRpT7YILAMn+vU/rLUJPSLnqZGw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qki1ra81wzjzbc17jfbnnp5maddyfdja
X-Rspam-User:
X-Rspamd-Queue-Id: 69293C0009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796222215-99198
X-HE-Meta: U2FsdGVkX18DcD2EKOD1PY+sg2ZyulAnA6DA8IXkYQLAFQrRs8nBSwp6VH8Sk0I7bEjeJnGxJmLF6lE+bVE2V+tAmWKDA6J/Hs+DMAk0MV9HXrT9ySrWCET1/ByJPw0LpDcn1cOGcP56iB35VFT1mg1CT3fK8GW1XQwBdE73P/sYPtpjlWVoB7Yr7wpkxPPO9ZozXWyYNUOfDjHBTgqmF4D+vC37OkSetH0RilBuspMsiFAfhPWzHVb+BMZp4V328LT47JC0EkIRQPNo/cXbeqkAc4Q3AfPwjUXsqSfk7uHHSP7u5M0/n5G6l69zjpWu50O5yNpEqvmHuEuAUOXQtPBbhCirJbdie3+mTjZz63SJ+pzHfR/W70HPkPZGq7Imt58mZsWRN3hl+azRFFzVLTyxvH4u3eOhknHwdn9m1y7iZc6nbpOO/gWFH8N41DTbaxnYr+F19qvtBnXPjQ5bPcyG54HGm4lPujzCyrtFhUI4TIqUGk/D7XCdP3YOpL+mvFYAf73btfu3DjtnaPHn2efYHHtzVJNmKybyh76JYIm3vjcRES930Y7BLy5KAqoT8iwvZLlR9BmcGpu1k7vAChfhfIbC49sxGHy33XRHcNfrgfTP+dbM1FyIHgzMMxjPMJVUf6VH12iurJ5+Ati32TpChhI8quRjE6DHrTGILbmy9qmAtJQG5FoUZNk4Y8Djjg8BOF43dXEIdncQtWomjf/YTzyTDlzUUUnTgdYOrL91aUXN1Bgn6enoxnom7Ab3MqtKKNwP2JmiAEh4m1QgwP0su6Ve/wWM4jalBpmwm5WWJCUezTquvrxaFAw7CTXnTycHbvGEJGxkNnWZGz4THy36YjE4Rc//F882l2oCNV5ws6ITIIR9WR5yauExuKrF5aAvb6sUiSi+slmK06exCY9xilOFfotJGFNHLFJZeGa4Q2IEZzUoA2XbIuzvoH/ZRWt9clCQgPYt92s+F8q
 Bo+4Hwt0
 Ie2I1QvNisXp8Pkeb6mTXM2UXqNxMtr5d+aRz9kEr4prCTiYfU7OpB0TpkhdwJM+MV5VpUpDsg1MMea8sun31q+uhrT6ie6hjn1S4vLj8FZLG3gpwODWoU1E5p+z4de9xGPb7xe8ifU7uVbTG3MVjOlb4F6qF11GfUNhxGX8hDBqldvIXBxWXwQaqZAKIzVZjyNx2u7WswXW1y0Rbzp1hn6/Nd+PyDNf+1Dtn/UQoNg0lCis+QFFf6/j/tP3sxUveJskTAPOL8ePxEyEpj8EXN2EEsLbkbC3KD4aZRUyHN9Bg1SjcoHy3VvtwJSR1UKq0sbAHE8KyQR8t3bQ6F3Oy6MtLsZuSSj3UXMlEdETUNzL1cm6fQhKqZpcCA5AEsni9A2JmBwI04VnhEqsnRO4NoP8Ps0K0d8bistlRHRx2Sftc1Pxc4sT1Vz8vgwaH3iCXHGfXd0ZUFQkIfJ9p9OmLgb+jDjGjlwrfGDplouN+GyDZKL68CnO9OzZIPb5gSHudxm2nhlApuMDHuGGSt5OtMBrCWK2OyOGz1XT9jNCCJHQn12bXDrVabrSsSYKBjGcTe8mnw5ovpGK8nB0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>

