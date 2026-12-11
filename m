Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD709606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7OAQVod
Received: by kanga.kvack.org (Postfix)
	id F03836B05BD; Fri, 11 Dec 2026 10:42:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB4B06B05BF; Fri, 11 Dec 2026 10:42:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCA416B05C0; Fri, 11 Dec 2026 10:42:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B41086B05BD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:42:14 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 54EDE40AB2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:42:14 +0000 (UTC)
X-FDA: 85532118588.24.15F3128
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9C74980012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:42:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I7OAQVod;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797003732;
	b=E/pHrmNIZB5dVt/myDFoorfK7/IgBNo8KuxyMT/6Eodl8mnx9ImDAsd9qsiKzeLXGolBOQ
	Pk/Tes/nX0+RjGvQnKMfpJRZOiwaU+KNfooxE2NItDrOQwIlHgAJjW7iOFFx2ipaaaQJb5
	V7seA7XgpOGlbLTaW1h94FsJWu4Nd1M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797003732;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9NR4g+FkzAby6rOfrY3F3hybT4X1HrOLIfsZrthzMWw=;
	b=UdRMj26ikcf2WZ8FRb4Bng0klCIG05b9repAJjv1+prPLhQXIvxRGdH21/7MPyI5Z6qi/q
	F7HADp0inwcV5xCPn0GUZhixJfqONsfK2N+NqQpSspDRIonQ903tiu3h4qLBAn3Ea2fGrP
	W1jSd5465X069j2il/IZKSoPB8oUml0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I7OAQVod;
	spf=pass (imf02.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18C5F6146B;
	Fri, 11 Dec 2026 15:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8DF71F01562;
	Fri, 11 Dec 2026 15:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003731;
	bh=9NR4g+FkzAby6rOfrY3F3hybT4X1HrOLIfsZrthzMWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I7OAQVodgXEdrikgNyWtua/aWpkY3ZNquGZTEIUOrZjNTsADkAEsjPNhBvudnSMf+
	 L4ZcGv24wkutn4OKtM0PLWLawPpK3N/tPHGbfAgO5GAEzxSW3dHfg6wEcVwl3qSfYF
	 cJVaCgjySCzP1S+/KoVmjsI+T/33bxVMF+jBUMtLqQjplhAfK+7pev6VkW6wt2CGX3
	 W5ETVV6cYppEniNVtwXzhZgc/cWuiDOGDAfKJR7DrRXCH6NZSeK+/C3+ACS6uLfQMR
	 lMzQK0gIZB+tth9hjIBkl6QY6clFB/fxiVFVe9qhmM+IJF8FTh2WuyRNQP4K7GXuFN
	 FmkzmBfRleZsw==
Date: Fri, 11 Dec 2026 15:42:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-ID: <axwZecJ1HHEPAuLs@gremlin>
References: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <786656ca9f7d56905c1fd5c959c511fe27394d8e.1796980847.git.baolin.wang@linux.alibaba.com>
X-Stat-Signature: kacj9grjprfw3ekej7wkwbcsbes89p9d
X-Rspam-User:
X-Rspamd-Queue-Id: 9C74980012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797003732-821413
X-HE-Meta: U2FsdGVkX18SbD9LEAp3rkvNLAyfBVljVNIeEa3cX8Zg6XKvaMOurdgXbhRC7yi/0Z9QdDxh3SY987KUdpayOCOcwA+2ouO7owgmCJ7mvY3XragGJ1OT9/AWVNrqjDgdsZdUBtnMImvIRpClU8ABqnfxMBwGlG9sDfTUdcmDau5RDG8xolSBICq6E8YAkcPjfrNGfB++VrLGzvUKkdtfZhwYTPBbi0gPAT3vLm21fMj5lfvmqeaIFT1yCDpsHzkbpV3UNAluIfXk1ph+27jcQyO/d69pBNbpkb1ASeNXXR5t+xXUvYE/P0pAHMr2iJXeDcMZycl/2x8t814g/SDDiepOZxinvN8CAKmYKqq6fMgXkrW5awVg0mIxuVksxBG31MvOu6sr5FQZ/s/NhXiKFhsJEs1Ek6sxbwj3Iv+l2KaDiabmKFcPAtkFjkVmtpJFEYsBeYSSDMdClZDFBG0sWq9HAfvRlfylKpX+R+fLe1nXd0Qh+CLGQ1Wn7hKXQL2oK/HVN2p8YTIY3QTIGPyXVv6uq1oXeKDkY9L1fDo3fiKwV7nOlzvgaNglrAvBPlFKzMQadQrCHnA14HO3HfmymnfNCgUwGKRqO22yY7SQff7t3L1//EqggEV2vH0CpJAamfbxX90RwJYSTfUAIe2RUlezRoZSGK13VDEDuXdo15Hku9vx4RC3C5HC0b3XPcBkZRah/Pwxm8gxHZLPJkzEluayayeK6sXRyNptf01YBobEm+EYmFIsridY83kK5Gn/VpPAa+XiYe4oki/zGzlUUTIu8rCoFFa96uuKz25auxegmmDH4F2tWq6Pm8fAgLAHxqDAQwqhi5RH8EPTWQDooyD5t++v74uOevnZyMUA+Jk8eizALhG+Nu1UwcC2traU1xq92vJ8Yi476A9vZJf7fTCD7mDGFJNOLxiTOcQDAw9uY+7Tuh219zZpF17kkM2kOxno0AhOh5Nu9PewA8q
 +43TaycA
 UQKhS/YgVrzBO5kGxEhz5/YeIeg+9hv47vG+na92WA+GbyhcitEQ1a0OfzQyCwKPsv9GBb693/MdYRcySoLk5s/1Z0zj0cdhKbf6xdt4+4w2TaVrhOo23t0p1QlmWVPKoiWXkcsRkFX3Xcz0qCSPJspssMpAXZG9cZdQalX0Ya7gLR4gcwCXh2xu+C+1cxGQn1Z77kVwn2kRd4MaKl4q5FNKrOsG+WRjkxVolVf46cJMzuARF4D1REu4xd97L/fnn+xB4YqnktDxHTG9LpeaxdFAr6d/717x2IVFSwgbxnsAxEDbuBY4uiHS07pc+6jlWhzvR/vXxukuKxhz6cmTG1YzWddWZlF6JkFu9DlqCSbW2e1Old67iOUhGnTVZ59qJi4iwVjNgFErwGzZAdfdAtx85FAWBeArwVfZib1KGMC0Mm5LmWOkfRi+8K1O0cM3Yi/d3QVBqLbv5+6XDbnbvlcpdWMDphSLYgSuPQdvBa0dWPDDxEya88rqUCC4WRfl92GhsNtG40unjEMs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:24:07PM +0800, Baolin Wang wrote:
> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> options are testing-only configurations and shouldn't be exposed via the
> shmem kernel command line.
>
> Additionally, these boot-time settings were already broken: 'deny' was
> reset to 'never' by shmem_init(), while 'force' normally failed validation
> because huge_shmem_orders_inherit had not yet been initialized.
>
> So drop these debug options from the shmem kernel command line and update
> the documentation accordingly. They remain available through the
> top-level 'shmem_enabled' interface.
>
> On parsing failure, fall back to 'never' rather than the configured
> default, so rejecting 'deny' does not unexpectedly enable huge pages.
> Update the documentation to reflect this fallback behavior.
>
> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>

Great, thanks for this, LGTM and:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
> Changes from v1:
>  - Fall back to 'never' instead of the default if parsing fails, per Lorenzo.
>  - Add reviewed tag from Barry. Thanks.
>
> Note that this patch was split from a previous patchset [1], and renames
> the parameter per Barry's suggestion.
>
> [1] https://lore.kernel.org/all/cover.1789701677.git.baolin.wang@linux.alibaba.com/
> ---
>  .../admin-guide/kernel-parameters.txt          |  8 +++++---
>  Documentation/admin-guide/mm/transhuge.rst     |  8 +++++---
>  mm/shmem.c                                     | 18 ++++++++++--------
>  3 files changed, 20 insertions(+), 14 deletions(-)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..325c43198157 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -7901,16 +7901,18 @@ Kernel parameters
>  			for more details.
>
>  	transparent_hugepage_shmem= [KNL]
> -			Format: [always|within_size|advise|never|deny|force]
> +			Format: [always|within_size|advise|never]
>  			Can be used to control the hugepage allocation policy for
> -			the internal shmem mount.
> +			the internal shmem mount. An invalid value falls back to
> +			never, regardless of the configured default.
>  			See Documentation/admin-guide/mm/transhuge.rst
>  			for more details.
>
>  	transparent_hugepage_tmpfs= [KNL]
>  			Format: [always|within_size|advise|never]
>  			Can be used to control the default hugepage allocation policy
> -			for the tmpfs mount.
> +			for the tmpfs mount. An invalid value falls back to never,
> +			regardless of the configured default.
>  			See Documentation/admin-guide/mm/transhuge.rst
>  			for more details.
>
> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
> index b187d618452f..e3e27ddaeade 100644
> --- a/Documentation/admin-guide/mm/transhuge.rst
> +++ b/Documentation/admin-guide/mm/transhuge.rst
> @@ -389,8 +389,8 @@ is not defined within a valid ``thp_anon``, its policy will default to
>  Similarly to ``transparent_hugepage``, you can control the hugepage
>  allocation policy for the internal shmem mount by using the kernel parameter
>  ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
> -``never``, ``deny``, and ``force``).
> +four valid policies for shmem (``always``, ``within_size``, ``advise``,
> +``never``).
>
>  Similarly to ``transparent_hugepage_shmem``, you can control the default
>  hugepage allocation policy for the tmpfs mount by using the kernel parameter
> @@ -401,7 +401,9 @@ four valid policies for tmpfs (``always``, ``within_size``, ``advise``,
>  Additionally, Kconfig options are available to set the default hugepage
>  policies for shmem (``CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_*``) and tmpfs
>  (``CONFIG_TRANSPARENT_HUGEPAGE_TMPFS_HUGE_*``) at build time. Refer to the
> -Kconfig help for more details.
> +Kconfig help for more details. If either ``transparent_hugepage_shmem`` or
> +``transparent_hugepage_tmpfs`` cannot be parsed, its policy falls back to
> +``never`` rather than the configured default.
>
>  In the same manner as ``thp_anon`` controls each supported anonymous THP
>  size, ``thp_shmem`` controls each supported shmem THP size. ``thp_shmem``
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 61e95d32b769..91564c38a69e 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -675,7 +675,7 @@ static unsigned int shmem_huge_global_enabled(struct inode *inode, pgoff_t index
>  	}
>  }
>
> -static int shmem_parse_huge(const char *str)
> +static int shmem_parse_huge(const char *str, bool allow_deny_force)
>  {
>  	int huge;
>
> @@ -690,9 +690,9 @@ static int shmem_parse_huge(const char *str)
>  		huge = SHMEM_HUGE_WITHIN_SIZE;
>  	else if (!strcmp(str, "advise"))
>  		huge = SHMEM_HUGE_ADVISE;
> -	else if (!strcmp(str, "deny"))
> +	else if (!strcmp(str, "deny") && allow_deny_force)
>  		huge = SHMEM_HUGE_DENY;
> -	else if (!strcmp(str, "force"))
> +	else if (!strcmp(str, "force") && allow_deny_force)
>  		huge = SHMEM_HUGE_FORCE;
>  	else
>  		return -EINVAL;
> @@ -5931,7 +5931,7 @@ static ssize_t shmem_enabled_store(struct kobject *kobj,
>  	if (count && tmp[count - 1] == '\n')
>  		tmp[count - 1] = '\0';
>
> -	huge = shmem_parse_huge(tmp);
> +	huge = shmem_parse_huge(tmp, /*allow_deny_force=*/true);
>  	if (huge == -EINVAL)
>  		return huge;
>
> @@ -6058,9 +6058,10 @@ static int __init setup_transparent_hugepage_shmem(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge == -EINVAL) {
> -		pr_warn("transparent_hugepage_shmem= cannot parse, ignored\n");
> +		shmem_huge = SHMEM_HUGE_NEVER;
> +		pr_warn("transparent_hugepage_shmem= cannot parse, fallback to never\n");

Great, I think this makes most sense!

>  		return huge;
>  	}
>
> @@ -6073,9 +6074,10 @@ static int __init setup_transparent_hugepage_tmpfs(char *str)
>  {
>  	int huge;
>
> -	huge = shmem_parse_huge(str);
> +	huge = shmem_parse_huge(str, /*allow_deny_force=*/false);
>  	if (huge < 0) {
> -		pr_warn("transparent_hugepage_tmpfs= cannot parse, ignored\n");
> +		tmpfs_huge = SHMEM_HUGE_NEVER;
> +		pr_warn("transparent_hugepage_tmpfs= cannot parse, fallback to never\n");

Similar here of course! Cheers!

>  		return huge;
>  	}
>
> --
> 2.47.3
>

--
Cheers, Lorenzo

