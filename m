Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FB13606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=K5AUe8yi
Received: by kanga.kvack.org (Postfix)
	id 29E3A6B05B7; Mon, 14 Dec 2026 01:37:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 247886B05B8; Mon, 14 Dec 2026 01:37:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 184656B05B9; Mon, 14 Dec 2026 01:37:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E942E6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:37:44 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 668C71C4390
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:44 +0000 (UTC)
X-FDA: 85541632848.04.91007A3
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf28.hostedemail.com (Postfix) with ESMTP id 4CC0BC0005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:37:41 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=K5AUe8yi;
	spf=pass (imf28.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230262;
	b=IkQsAodEN+ZpO0N0WBZRaoldayyldW8xe/tYb2zOHeNfhRvqCrbsYCZfJpXeo3knNtKo7M
	ungS3B+g3UyU+zoEQ+JvIi7bfxXJ6VSeSwh5aEZ9Sqtxa4WHNKaRUQjVXwYyYhhhVNgre4
	jsZ54Lbd7S37zLfeGMTEJsPo5PhWiQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230262;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n8MyzmpLACFrL0wySi1HZQgKnl46c7g+Y6CS5qmImzc=;
	b=4Vm49LrOdO+qDpsxx+pL4/j75dbWE/UKyXeLduIwuMagJcOJUPCirPrX34wU47Y1oic+LA
	vZNJ7EQIF/6XtgGN+djUxuvvA34LnUhfm3Q0P867QhRhRRwFQ0kgI9CEKB4TjDvSCBO0Xp
	k1uhNUaTsjSuBgj+WR9G+cqE2xwDFeU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=K5AUe8yi;
	spf=pass (imf28.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=longwei27@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=n8MyzmpLACFrL0wySi1HZQgKnl46c7g+Y6CS5qmImzc=;
	b=K5AUe8yin3bnbbt0vT+tQuVyVrvZVSa3udj+i0TdeZyJk6WJF++o3kvaXSOwz6BMbf7nBgJCG
	TbVJVqlEfiuP1ZIMchHBWbwTmONsGNKgOWQdJd3Iwq3ThEHFaid2diqK+cqbD5jg6IptLJzD+ZW
	vYYpuYxd/hq0W7QDu9aoZD4=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jnr6N6FSnzcb1f;
	Mon, 14 Dec 2026 14:35:56 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 31E04202E6;
	Mon, 14 Dec 2026 14:37:37 +0800 (CST)
Received: from [10.174.185.4] (10.174.185.4) by kwepemo200009.china.huawei.com
 (7.202.195.26) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 14:37:36 +0800
Message-ID: <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
Date: Mon, 14 Dec 2026 14:37:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
To: Mike Rapoport <rppt@kernel.org>
CC: <pasha.tatashin@soleen.com>, <pratyush@kernel.org>, <shuah@kernel.org>,
	<akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-2-longwei27@huawei.com>
 <179716038181.3624414.4279812146678345240.b4-review@b4>
From: "longwei (I)" <longwei27@huawei.com>
In-Reply-To: <179716038181.3624414.4279812146678345240.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4CC0BC0005
X-Rspam-User:
X-Stat-Signature: zhzxwb85q9treia4mmrdwdn1m9rt4rhy
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797230261-207824
X-HE-Meta: U2FsdGVkX19K+PQ3rGB5ltsSQ2Q82g2e1VcOmK7n9eJ0jZWd2tRz2irtYUbrPBZTjRgdRrKWqBjgZStPkq3xRGY9JTzDM/g3ydsJsZ5XkPuyD0NdP7obZ/JOt4p63vTVVuGLg955Y2zHL61IQwqZX/4DPczfjdgZ3g629XzRSYEDbJ5reLAL4LBmKoYZmHyIJaW6l/1dO7SoxnpHgpcS3Lr2RBY4Vsk1jlA3F+NLodDe9IsNm292tGcqYn8Y66SG+ok+qwEhI8TybCp6Fvi5PAcxyhQNWlIg74BkqtzkggSgHS1ICtSKQm2tB8yO/lNExCykHqkvuKEAM4NjfQ4M3BKV4PGXiTA1ygi5SzgKyaom3Rlg3xhh/nE0nnMvqYbWVZSRdGk7Cr9jzPQUP/AvrQd26lN6HnqhbDHgimJo4I+qL1Eaul99aEPlY5H7bFaMSLb4spvU4V83QtCed1ZxjrP/zeSfCdRH9QCpra2vvEkHdgpQF9IauR/AznOnEeZki4fmFEJSzaCqbvrAUZBGwTf19lfSKUczXx9X1whlVdYK5Q/KTPimnK716drmyvDfYTXi4J6EVRLy+AkyKS2mhxACMZbXejVqwjO3aXBWzbaO6/dXPAtEoJKCQwY8wnmdznusQNg1yiKsZuLaUxUGiwT/mbfNyqegLewMzmFa8y9+MBSogsu05Ts3ajGdgV7Ze5ErDVR4i/QxcUW4PZEWWox+2kYniGylquHcwBh69gw9vttGzV03dwhVkyNkB/qMEnuvKCfRg/UF+Zep620of1FlzoFLiQigCxLWAjAoOhFd2wy5nE1YLTEnLQCDUfNdvdGlQHRb2O9m6/YObl1V190zPH4pKdTY/d3AMYHQO3RckUsujvxxOPaZ10+gypGJFMuFbIKvmyAJ66Xfag5mBYiTtDMyxpWue3WXuMSA1Q/oJfTHGp2/mVb8BTX3F9QZTetIG54/H3zDu/MM04H
 FbhQpU/L
 jI5aE4jp02hTcS3ysp/fADNps/S2J8EW1Ec4ts6M1JhnqpI+OsoaqZWHHRg0lPRTqn5yFxu9jUaZAmWl/jyhIN7mFBQmYnImJUOpM/zKiZth2qTSPGa9OxjDfiYEbpk94trDq+tPRViSM0DuHJGE0S7vPoGa7v/jbKfMAhYxxquzhIYjwD0cnX5QuZD3hAPiwSH4sqI4SIwd7sGhY5HyLUm68ZOmY7vXLYgFQUkKcj3TE0feCe+3/PfuBIlHQLgYlKk404KyRG44VXi1EpfonP/GP6qJ+W01JK09AjDKuK3OfXf0tgA89TRc1FcJqtZm3mzIMMhar4YH9yNAnI/UMlGenZ/vfxBwAovuEFwnCyW79qJWsoKTgPE2Jxhw1ovidwPdy221UjbRBZWf5V8NcR0JcSK1vbLsraPbPsKHFFD4Ul8FYdURRHYoHohVQ8g6WK8PxqIbNMLFnioDgKUTB/Jn29HwDCGNNlnsf+bH/FhN1QlsJj4mXBxLq4rYw/DYjMjAZAkXhdIczZUwPny+JkPd6EI8ysSTepLQxK5TrW8MWK1otD4YUyLxZrJ62l5eX5Bfh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks for the review. I agree with your points below and will address th=
em if we keep the freeze-time re-sampling approach.

However, Pasha suggested a different direction: disallow altering a memfd=
 (including F_ADD_SEALS) once it is preserved, which would make the freez=
e-time re-sampling unnecessary and remove this class of corner cases alto=
gether. I've replied to him separately to clarify the exact scope and err=
no. If we go that way, this patch would be replaced, and the points below=
 about the freeze path would no longer apply. I'll wait for your and Pash=
a's input before respinning.

=E5=9C=A8 2026/12/13 19:13, Mike Rapoport =E5=86=99=E9=81=93:
> Hi,
>=20
>> A seal added to a memfd after the memfd was preserved with a
>> liveupdate session is accepted without any error, but once the kexec
>> handover is over the retrieved memfd no longer has it: the change
>> silently disappears instead of being rejected.
>>
>> memfd_luo_preserve() snapshots the file seals into the serialized
>> state, but userspace may keep operating on the memfd until the
>> handover, by design, so the preserve-time snapshot is naturally
>> incomplete: a seal can be added at any point in the window between
>> preserve() and kexec.  memfd_luo_freeze() only re-read the file
>> position and retrieve() replays the frozen snapshot, so those window
>> changes were never picked up.  Freeze is the last point before kexec
>> where they can still be sampled; there is no second chance after it.
>>
>> Re-read the seals at freeze time, mirroring the file position
>> handling: freeze is the final snapshot point and changes made after
>> it are not preserved.  The new seal set is only revalidated when it
>> actually diverged from the preserve-time snapshot, and the validation
>> must fail here rather than at retrieve(): while the old kernel is
>> still in control the live update can still be aborted, but after the
>> handover a seal that memfd_luo_retrieve() cannot replay would already
>> be past the point of no return.
>>
>> Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
>> Signed-off-by: Long Wei <longwei27@huawei.com>
>> ---
>>  mm/memfd_luo.c | 27 +++++++++++++++++++++++++--
>>  1 file changed, 25 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
>> index 6b68220275ebe..08524125475e2 100644
>> --- a/mm/memfd_luo.c
>> +++ b/mm/memfd_luo.c
>> @@ -54,6 +54,9 @@
>>   *   File seals set on the memfd are preserved and re-applied on rest=
ore.
>>   *   Only seals known to this LUO version (see ``MEMFD_LUO_ALL_SEALS`=
`) may
>>   *   be present; preservation fails with ``-EOPNOTSUPP`` otherwise.
>> + *   Seals added after preserve are picked up when the file is frozen=
 for
>> + *   kexec. Freeze is the final snapshot point: like the file positio=
n,
>> + *   changes made after it are not preserved.
>=20
> This is not true for every seal. memfd_luo_preserve_folios() pins all t=
he
> folios of a non-empty file with memfd_pin_folios(). With those pins hel=
d,
> F_ADD_SEALS(F_SEAL_WRITE) goes through memfd_wait_for_pins(), finds the=

> extra references and fails with -EBUSY after its timeout. The same appl=
ies
> to F_SEAL_EXEC on a file with exec bits set, because there it implies
> F_SEAL_WRITE.
>=20
> This behaviour predates this patch, but since the text now describes wh=
at
> happens to seals added after preserve, it should say that F_SEAL_WRITE
> cannot be added to a preserved non-empty memfd, so that users are not
> surprised by -EBUSY.
>=20

Agreed. I'll extend the documentation to state that F_SEAL_WRITE cannot b=
e
added to a preserved non-empty memfd and returns -EBUSY, and mention that=

F_SEAL_EXEC implies F_SEAL_WRITE when exec bits are set.

>>   *
>>   * Non-Preserved Properties
>>   * =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>> @@ -322,7 +325,9 @@ static int memfd_luo_preserve(struct liveupdate_fi=
le_op_args *args)
>> =20
>>  static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
>>  {
>> +	struct inode *inode =3D file_inode(args->file);
>>  	struct memfd_luo_ser *ser;
>> +	int seals;
>> =20
>>  	if (WARN_ON_ONCE(!args->serialized_data))
>>  		return -EINVAL;
>> @@ -330,10 +335,28 @@ static int memfd_luo_freeze(struct liveupdate_fi=
le_op_args *args)
>>  	ser =3D phys_to_virt(args->serialized_data);
>> =20
>>  	/*
>> -	 * The pos might have changed since prepare. Everything else stays t=
he
>> -	 * same.
>> +	 * F_ADD_SEALS takes inode_lock, so sample the seals under the same
>> +	 * lock to get a consistent final value.  f_pos is sampled here unde=
r
>> +	 * the same inode_lock as preserve did; freeze is the last snapshot
>> +	 * point for both.
>=20
> The inode_lock does not serialize f_pos. f_pos is protected by
> f_pos_lock, which callers take through fdget_pos(), and lseek()/read()/=

> write() on the memfd can update it while freeze holds inode_lock.
> Sampling f_pos here is fine as a snapshot, but the comment suggests tha=
t
> the lock makes it consistent, and it does not.
>=20
> I'd keep the comment about the seals only and keep the ser->pos update
> outside the locked section, as it was before.
>=20

Agreed. I'll keep the comment about the seals only and move the ser->pos
update outside the locked section, as it was before.

>>  	 */
>> +	inode_lock(inode);
>> +	seals =3D memfd_get_seals(args->file);
>> +	if (seals < 0) {
>> +		inode_unlock(inode);
>> +		return seals;
>> +	}
>> +
>> +	if (seals !=3D ser->seals) {
>> +		if (seals & ~MEMFD_LUO_ALL_SEALS) {
>> +			inode_unlock(inode);
>> +			return -EOPNOTSUPP;
>> +		}
>> +		ser->seals =3D seals;
>> +	}
>=20
> memfd_get_seals() cannot fail here. It only fails if the file is not
> shmem or hugetlbfs, and the same call already succeeded in
> memfd_luo_preserve() for the same file.
>=20
> The MEMFD_LUO_ALL_SEALS check also cannot trigger right now:
> memfd_add_seals() rejects anything outside F_ALL_SEALS with -EINVAL, an=
d
> F_ALL_SEALS is identical to MEMFD_LUO_ALL_SEALS. It is only useful if a=

> new seal is added to F_ALL_SEALS without updating memfd-v2, so it does
> make sense to keep it for symmetry with preserve. But the commit messag=
e
> presents it as a necessary abort point, and it should say instead that =
it
> guards against future seals.
>=20
> Because seals are only ever added, the "seals !=3D ser->seals" conditio=
n
> adds nothing. This would be enough:
>=20
> 	seals =3D memfd_get_seals(args->file);
> 	if (seals & ~MEMFD_LUO_ALL_SEALS)
> 		return -EOPNOTSUPP;
> 	ser->seals =3D seals;
>=20
> with a negative return value handled the same way if you want to keep t=
he
> error check.
>=20

Agreed on all three. I'll drop the memfd_get_seals() error check, keep th=
e
MEMFD_LUO_ALL_SEALS check for symmetry with preserve and reword the commi=
t
message to say it guards against future seals rather than presenting it a=
s
a necessary abort point, and drop the "seals !=3D ser->seals" condition s=
o
ser->seals is updated unconditionally.

Thanks,
Long Wei


