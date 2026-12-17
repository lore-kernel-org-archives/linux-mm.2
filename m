Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA722606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h27xnJYG
Received: by kanga.kvack.org (Postfix)
	id 06CC76B05B1; Thu, 17 Dec 2026 05:19:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F11A46B05B2; Thu, 17 Dec 2026 05:19:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E01256B05B3; Thu, 17 Dec 2026 05:19:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6C2DE6B05B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:43 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DF047140295
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:42 +0000 (UTC)
X-FDA: 85553078604.11.A88F8F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 493F61C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:41 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h27xnJYG;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502781;
	b=ST0JqLbaOzhh2e5bwol+oEGAAZ4fWJlFQYEnt6yMhYCi4lybp+W8fVosIihi+TZwu+ar/t
	ZMlUl4ycSWE/sod8nhvb50bR4EGNnQ8Rs0DbiTzI0Ku4wqHGcCOIuFtt/O5NZlHZvLWjmW
	i8sAvSfSXEVJiIKbgLzDT2xt+FbPZ8U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502781;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9CnNvE/VdDQL5KH016k0LSHUsOsqA97uF9BEBvRqkfI=;
	b=jFWTx2K6iHGr3DcWsNtSCVXullK6oryl6ttQqnlb48ttE5GkRCUHUWBe774lOCQjKCpwQY
	se3bu1StmK41NaoQ+sj72l3RHk725mjZmW6UuMb66Qtz2FQDbxazxuVUSDqyPCnJ3KcFNG
	T9m3CoiL+k6PkMyUIIr5KzeGFl+maB0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h27xnJYG;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C990E621EC;
	Thu, 17 Dec 2026 10:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74DA01F01564;
	Thu, 17 Dec 2026 10:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502780;
	bh=9CnNvE/VdDQL5KH016k0LSHUsOsqA97uF9BEBvRqkfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h27xnJYGj2xMFx1gBDPzBb2iHOSC/JLgtgqLZGzT9xkw3APd6gvaVowjCVM2BqtiN
	 I4DGR1NUqBR5ftXFurNvxYCPf6o5EF0YMxh+fcdBtELODXP4iod2jJ3IvNQMtCAf7c
	 MogE7fudtZXLmS6bDRTC8TjiILphfR0L20GJQ3YmWPGQf9WAYRUKrmDEk89ifwIVvu
	 rGymGZ80ou2PfhFF7nTo6K0KvNgB3s6DDxzz1U793j24q0sQ5h0K5VRMPLeK85VPuQ
	 G85bZDzcZyFiujnZ9bPPG4n1Mis/CLvma5TDdUFOnZrnJjPG8g4U8YyeTzxYF4/A3J
	 yd14xn4BX1yIg==
Message-ID: <sashiko-outbox-274974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/40] nitro_enclaves: Add NE_ADD_ANY_VCPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <60eff6bd78ab07ef423375e6f4f86e5cf4ceeb12.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <60eff6bd78ab07ef423375e6f4f86e5cf4ceeb12.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:39 +0000
X-Stat-Signature: 8yg7khemsptnebmhf98g6br6yt9oucbi
X-Rspam-User:
X-Rspamd-Queue-Id: 493F61C0016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502781-831452
X-HE-Meta: U2FsdGVkX1+H+OIqUxn+iEANlclqoHUAR3ASFveYOjvzkxB6w9fE23aiPmKVS0YMJLyIS8LvrUQKdVuLPTbw+CmjBBtNYrtyyZStOG0SEctzUpS9kqvM5CcHfYr5UJL9v9zu28nDS/dev1LY1b2QqNUMWSyl09zw3gM72eZjjrXOpQz2EB1QXw7vWt/vGrN29NRGkTWcA0YDkDH+3GZ/vdoE7Fc5HlPgzlGMey38yyFEGnirwN2Rqhsl5xkSNkzUm+ufewl6s8A97ao6c4iCTeGVtLiWGzwYopmkv2G1P3kGQxOeWF0l2dTjJ1sfNm92O6nsDat/KtAaAaIZd+3I8kVSgOWag2Atbilc1TMPk37ZtwcQExL0CiAejgX0k4o1HkUD3Wb7UL5q8yWveOJXrZKtL1N0mScjX58JFMmzY7VaQ4dySOD427mfH4cstytXFeS5KZ5EY76UGQko319NHMjC9ZzbqrsGhwfHYl1O6hLop8MsbPN5onF7Y1PmTCl6xiSVTRRjCBkVXksKWppbRNgkTGccNahILDXikPB9TT330vee4zMhtFe5mbGViaL8My1NqEbSoLjp0PbXbKead9iNvyJ/vUxWFpnFPDs/FN3MmrQXDZr3af+9X7ir1zhzEpNrCFH/I6LQ5knGCPiSnxgzEYnWemulue9BASBqVfbUL7oqOooAD/kWmWeffDeJ9gMIm1NhVo6g07l/51KTeyval42pJx0NTqI18QbWO3C/xsZrgGLzZvBD9RulfyVVTMP9+s9JNMlptaHPf8Iz3OC0l3pXh1yigk/0tZ931Vw3YLkvWOXSjubO27AFXPM75hCg/vogsRSaJmyXz99tytSladLF/BgFuqQu2BMH4VlJ66QXBj3BJDgbzylAlBoeYAedVZqMlLGCCU3lzk3AMMOOwLud74MjWkZCxt0DGOZy5/LIRbgOaBbSxVQcit3nDqJZIJGikhmOx4MXVJA
 CYtQHH0J
 y33ih3h/odjXKDTXVrPpnJ6hWvzmXy6oEmrDOJY8XzYNXHYhHjzeNQMtEMChdjANxNGrCcTKqb012Tg/1czC+CusWL0xvsboQ4FYETp5bQecwHfGQ4HxeiGfCZVEPibeK7odIdoI0VpHIcpX2DSzwB8AH2oQObwZ3BjjHGTlWAG1LbFSOjqWy5QmRJLdP+W3bz/Q105Iv0bZSw63HoZPrSIvnhuWEJODH0SfToj7Cb0TUeCAJFi0r+XqoN6PjVg8UuQXCSUHCNHljdk75dodOqdKo4egC2+5ChlFj+L/tXf1ndNwDUM1orDVyxEd3pbAl2a/YmyWjL9hMhhk9lls526j+mm1V5UKjvvpibJeyQIztPf6CFJTomH5p7iX9LlVc10SknvXdnVu8lfAewi0Xj+B2LpYZRpsmHCm7dG/e0ocuB13c30KFdcrRS+5YRGKiBiaiQIMGfyuR7HTw6rVkpNJPIweUQcPetl+KyEjf8G/reoTSgjCvHcuu9FDiyzY24ZPy1CGG0T6oY50dbZRO/xuJVYIJKD5tC6futdDTOe+W4yVsbZaH8OoPwWUUdLNkpxR9AfuJFYNnQ+lQLVrlM1ZsPpUr9d8kJsgyC7kPJtOrMvujSRS5yoQOQAv5Lyfl4MWRTf/SNv+TeUljhI1/kZt3sVdbi+Lclk8ssnsQMykrBoO9/uBNsNzMyCahxvcEQu8CY0vAVt2NjcXaf2oyG/ekqyV2LcdHkr3m8JJdb5zeYmfO7ANIM4uCcd+tVYMGeO8qZ16h6pEEu1CIZ9pGsq4AdFmfvFkA2vs9CEEMfGwHwOF9LptYIONs5kTlN8hbfIAc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: missing core rollback on NE_ADD_ANY_VCPU
  failure
--

commit 32a66dce1e878f33792123392ff0d5b40fa932d0
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ADD_ANY_VCPU

This commit adds the NE_ADD_ANY_VCPU extensible-argument ioctl to allocate
a vCPU for an enclave from a specific NUMA node (or any node via
NE_NUMA_ANY) and return the chosen vCPU id to userspace.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 18521e68493bb..8c3e8d0354e51 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1711,6 +1734,73 @@ static long ne_enclave_do_ioctl(struct file *file,=
 unsigned int cmd, unsigned lo

[ ... ]

> +	/* Extensible Argument ioctls */
> +	switch (NE_EA_IOCTL(cmd)) {
> +	case NE_EA_IOCTL(NE_ADD_ANY_VCPU): {

[ ... ]

> +		rc =3D ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id, args.numa_node);
> +		if (rc < 0) {
> +			dev_err_ratelimited(ne_misc_dev.this_device,
> +					    "Error in get CPU from pool [rc=3D%d node=3D%d]\n",
> +					    rc, args.numa_node);
> +
> +			mutex_unlock(&ne_enclave->enclave_info_mutex);
> +
> +			return rc;
> +		}
> +
> +		rc =3D ne_add_vcpu_ioctl(ne_enclave, vcpu_id);
> +		if (rc < 0) {
> +			mutex_unlock(&ne_enclave->enclave_info_mutex);
> +
> +			return rc;
> +		}

[Severity: Medium]
Does this leave a newly reserved core stuck in
ne_enclave->threads_per_core[] if ne_add_vcpu_ioctl() fails?

When no undonated sibling remains on the requested node,
ne_get_cpu_from_cpu_pool() -> ne_set_enclave_threads_per_core() moves a
core out of ne_cpu_pool.avail_threads_per_core[] into
ne_enclave->threads_per_core[].

If ne_add_vcpu_ioctl() then fails (for example, on a SLOT_ADD_VCPU error),
the core is never returned to ne_cpu_pool and vcpu_id is not set in
ne_enclave->vcpu_ids.  The core stays unavailable to other enclaves until
fd close, and ne_start_enclave_ioctl() fails with -NE_ERR_FULL_CORES_NOT_US=
ED.

Rolling back a freshly claimed core on ne_add_vcpu_ioctl() failure would
keep the enclave and pool state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D2

