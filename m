Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3015A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrVKoqjT
Received: by kanga.kvack.org (Postfix)
	id B1BBB6B05B2; Mon, 30 Nov 2026 13:48:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACC116B05B3; Mon, 30 Nov 2026 13:48:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 993EF6B05B4; Mon, 30 Nov 2026 13:48:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 767FF6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:48:45 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 19B28160BCD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:48:45 +0000 (UTC)
X-FDA: 85492671810.09.C1AC506
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 37BFE20004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:48:43 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YrVKoqjT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rafael@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rafael@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796064523;
	b=3pE/Yfu68e4cTZg6DNgwCmpEL0zB39d6mX/pT/o4Dc4KgSyCe1jf5BCdlCZnyC4FIB1oEz
	/A9be2n7Yr7DILDesYWbq48HV3uVy/EHD1aEngyK+PHaGOU6hTDEz8VQ2s9xlgBzUa+JJh
	p1bx9YIs+pVboTm3LcZyq7N3lrz1SQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796064523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fxUWrMGLqSnnRy8vDkaiHnyx8dzbe7jUzxMnSowwLCU=;
	b=CKp6BlPPi1g+naU7zpx/d8faktr2EDhhNhCO75PfjvJAEoaMroDpgtq6m94A81K1dudZDC
	wfXH6tluszM1cW2rHad7vAfy8gK68EcAAuITG9CZZg7nzSnGa+UR8pHmO71v8ZUAiLsLug
	RdLgAARLIzyt2r03JSr2k0jGneqfzeA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YrVKoqjT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of rafael@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rafael@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E48A448CD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:48:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4BEF1F00927
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796064521;
	bh=fxUWrMGLqSnnRy8vDkaiHnyx8dzbe7jUzxMnSowwLCU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YrVKoqjThAeNZrDD2GFql+KYQjcZXCUIpaMRMAPJ11ou883UFQYj7Ej+N//RtONNz
	 TDIqpN1tgYMrJc0WOE2DLC1u44PZhxrlXSLfJ3Dg8qpHGrDij7sIu+xRDhiy9EWBTe
	 msl+5alWo2mLL43R5pOh5qxIkFa/eZ0ocJl5jl1dZ76Ghznpme7vP459RqAVu+CL0Z
	 ofz99WV73khLnalksN21CaShIrRZvrow0Y+7v92mAkCa3sF5I2SLAwthnPcJYzT8M2
	 wCxtPMrlFMa+rr7pqh40TVmSG9tEdaCCpOZ17zTP/1kac9RyUJT804BX1iFNt+j8Sx
	 97l0x/9+cSIJA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14470729eso9695320e87.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:48:41 -0800 (PST)
X-Gm-Message-State: APuU4Z+Gj6iHbdkyTaL0hJWToAiEIjvadn66BFHOttCcSdOhbocAZnGr
	ACN23DRMsnZYxMVpzaAWFZMPfADMOfi2ASljM5bPeuM44lVAIaURC5/7vxEAH5Gb8uvKGwwmB6I
	wdkbqQM5VEme/gVDpjLZSgVPBvnMtH+k=
X-Received: by 2002:a05:6512:b8a:b0:5c3:538c:ba09 with SMTP id
 2adb3069b0e04-5c3538cbf4dmr1657862e87.5.1796064520105; Mon, 30 Nov 2026
 10:48:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
In-Reply-To: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 30 Nov 2026 19:48:25 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
X-Gm-Features: Aa3M54r6GHN_dNFaTha4-t_9zpYQ_RWuxaCvQjsKzGyCMLpCtEFyQsFaBtIG-xE
Message-ID: <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-mm@kvack.org, Andrea Arcangeli <aarcange@redhat.com>, 
	Dan Williams <dan.j.williams@intel.com>, Dave Hansen <dave.hansen@intel.com>, 
	David Hildenbrand <david@redhat.com>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, 
	Luiz Capitulino <lcapitulino@redhat.com>, Matthew Wilcox <willy@infradead.org>, 
	Michal Hocko <mhocko@kernel.org>, Nitesh Narayan Lal <nitesh@redhat.com>, 
	Oscar Salvador <osalvador@suse.de>, Pankaj Gupta <pagupta@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>, 
	Wei Wang <wei.w.wang@intel.com>, Yang Zhang <yang.zhang.wz@gmail.com>, 
	wei qi <weiqi4@huawei.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Mel Gorman <mgorman@techsingularity.net>, 
	Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Duyck <alexander.h.duyck@linux.intel.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 37BFE20004
X-Stat-Signature: 638soa96tpeaqt9rsdtkn5ahzm7okqcd
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796064523-579690
X-HE-Meta: U2FsdGVkX1/mHQ4qwONd7OI4PjicfDkNZ/gAOiKs1wC2LLI97iBPKGo/d4KZY/h0JhWlSGvVI7vF+rEnNUJyWc77+s+jqJTaRuydHhFbztnW8IDotR4M0Vy1oFXdkByce39Ud7lsxUednDlowy+Ov2qrgG3O1RgCW3WQDdt1UcxCO1RocqTUDcR0BAuFtHp+8c9++Zca90ivDRF2PvRN5s7UldDdHFoJ7nCUe4xXcVD8ck/IZ/7xfWP9FlW95lA0vaH7E5TUtpbRmXja7rxSe70VEjw7ph3TvhdHyUGucRyj6ORS1EmU54CP5hE9esKzQjL9TsIpucZD42srhW2OHbLmdQmRafeAhS7Eq9u2tRnHWShyIj32LjPBCj7vk9taznSRvM5Bi8zbTIuMR8IPRfv+gSG6Fx4tx0juAxjSGHnFoixTkwK/uH/13KJ9sGllIKkOk3XLU9w3Xoa0n65BJg5QUwINsIQVyO0JxNkMgojr7l6ujHo87sKnNAhiuh4xZoCRHPeFNNQbzM9lJasOzER6dJuRTgvigvFvcWlyafBlieFpA0ILw57z0ES3VJQ3sxcCAIYtm4XcGC1A/0Lhvsrd5jdkeyDEgSpjA/LhpxiSRSIZr4ahpABSGMGLbi/CCbQpW9VntD21vlmP1EuVNa9hV0HlsldNrGcfxkKbs9zwh/Xxm8L5iy5qFnJKMWB8quoo4Jc6jaJiAhedAw9kZA6xjabdv+2YMGfZf3bgkQU9iYBltiOXLhGE6uMSs2nlD3mLVHnYkyJYVISvCRVMG1X3C3bp4Uaz1v7+zDz20uIMinE9DOPkCgoZU2rv2Mj7zfGysbds6j+iIOmBte4PaiJjf4ko3F1v/9ah0YWFsgekJCHSzchr8q9q7nRjPnDbWz8bJ3Ol/I20IBOUTM5sXBY6azOFOZwy2BFASj+u/E7H+f7RH7BYYtcj3eSBGQd1QchXLQXx6kfXrVGyMhb
 ZUQw6zpM
 gqkhEz7Pj3T8Qjk2CJT9bxBzIDfNBW8aQ7FAbvmXJA6yOVSRd/sxNqbpfP0TbdxBhHsXG/wVfjvNP0E7gzfXjtv3tGZfvW0hr8MfLwQDGb89qNvrCnKpcyElbenQW36NoWA832x/v+EC9bzMcCJCEFMTlstBofpTKgiJJB7msRGn+5T3EEWkKCwI26c4JE1ouKm0j+pUn7Glrjwx7mYlBeXFgS0HQS9AdwpiCLMcUaocWnTJvDtMzvgxSpO8m9z790e5pFFizAH06lY5/cium1/g56ir6rxKBbrdI9KAaZelzBDnTKIndKpJB+R2kd6eskaXFRUefO+TOV9XANpQjyugYTGWyFWHryEQSVvqnJv+1JR6tpAWT8uS6byNc8tfT2BrhQLwKaVrV1gAZ9twO+1q54IBtyJOHfZxE95T7itcTCrfz1ts7lH8X2AaLW1tNg8p8Cn8Vfo8sqMsg/nRhPV0EgLNzGu017x2DWMWddmKzs/+dInAWM2uI6K7OWRexZ9nfR6CYTxcGydhCJS/OFoYpzlCTKos6Y3vExvb9t1UYFT+OO4GoVzsvfb0xCAASYmqs78YjfVZfnZz9wlbCKPhVrfEkTiaL9TBakqUNqTPuFFrvbcJXy3eNrnKxi4AWxkDb80W0dgl77eKzt3MqpuTKBPQLv/6fyXY31JEUeFp+d7/o57jSjvKKbETP+3fKX7eGzys2hYUC9IMcsXPHmfhho/SxmtLkgGQgzzeh1nAl+xSuiICw2LNnyNL9VkK6Nzo09pj80/SJbh0isnVi2H482vFm5xiMpV5fz+HhyDrU63WaUKm0UwS6a9Z49Fnklm16zyMbfkfFVI7wRlC7VIt6ax+eV+QgkyLV0/7p2bVAs/B2nP8P0hF/dJbK6iB8y7NX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 6:03=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> Free buddy pages are excluded from the hibernation image, but the struct
> page entries containing their PG_reported flags are saved.  If
> PG_reported is set, then after resume, page reporting will never report
> these pages. But this is wrong: the restore kernel may have written to
> these free pages while loading the image.

Why would that matter?

The image kernel will still regard those pages as free, won't it?

> Clear the flag on save.
>
> Fixes: 36e66c554b5c ("mm: introduce Reported pages")
> Cc: Andrea Arcangeli <aarcange@redhat.com>
> Cc: Dan Williams <dan.j.williams@intel.com>
> Cc: Dave Hansen <dave.hansen@intel.com>
> Cc: David Hildenbrand <david@redhat.com>
> Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
> Cc: Luiz Capitulino <lcapitulino@redhat.com>
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Michael S. Tsirkin <mst@redhat.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Nitesh Narayan Lal <nitesh@redhat.com>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: Pankaj Gupta <pagupta@redhat.com>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Rik van Riel <riel@surriel.com>
> Cc: Vlastimil Babka <vbabka@suse.cz>
> Cc: Wei Wang <wei.w.wang@intel.com>
> Cc: Yang Zhang <yang.zhang.wz@gmail.com>
> Cc: wei qi <weiqi4@huawei.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  kernel/power/snapshot.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index d5dba0e50b2eb..82775e91f79c5 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
>                 list_for_each_entry(page, free_list, buddy_list) {
>                         unsigned long i;
>
> +                       /*
> +                        * Free page contents are not preserved across hi=
bernation.
> +                        */
> +                       __ClearPageReported(page);
> +
>                         pfn =3D page_to_pfn(page);
>                         for (i =3D 0; i < (1UL << order); i++) {
>                                 if (!--page_count) {
> --
> MST
>

