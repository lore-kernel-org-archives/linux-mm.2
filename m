Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CD70606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ar58shO4
Received: by kanga.kvack.org (Postfix)
	id 32E166B05C8; Thu, 17 Dec 2026 05:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DE036B05C9; Thu, 17 Dec 2026 05:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 180786B05CA; Thu, 17 Dec 2026 05:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DB1656B05C8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:13 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6DDF940280
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:13 +0000 (UTC)
X-FDA: 85553079906.25.60F3640
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id C8ED6A000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ar58shO4;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502811;
	b=EFRa5c6U0aamqmP/+8JcMl9Md/CW1MtZBDwgqtXnu7oTAF52L5fYWJ0WIk3ruvlVTd9ybc
	tDwa7WF9FTvpTN/x3GyD0RNWg6vbLz6keycrqdzOmnP4x4eRvdBqIFVO/QxLbL+WoiUPq2
	tEuZkfYdj2+6D7ahydvFrWv9QmzLS5A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502811;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KH+hKPcmbdz09xlSOCmuUWZcz11WoS4jwQgECiNsm0g=;
	b=XWWzffFFLeJFBx6cDkQmh7tHJUpBIr+0W3mBxvpJEy1OEJVrxJmtrygo5gVj6N07mJk+q1
	8BArzuIgZGVc5QVIFvoUr3f+RGUrxFL+6xmCbiJgUjbDD2JQ9cOEnGxx7MFDL19GLq0oX4
	Y1vokwhKDK7WMs1b0ahjMfiYK3E9FHY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ar58shO4;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 63E3162273;
	Thu, 17 Dec 2026 10:20:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D111F01566;
	Thu, 17 Dec 2026 10:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502811;
	bh=KH+hKPcmbdz09xlSOCmuUWZcz11WoS4jwQgECiNsm0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ar58shO4z5dc2lcLP9dqWwoEpaTIdGimIwTep2gpllB7ZlwKzvKoE2Y5w6ACjmjrj
	 cXFifM8yL5lDr+UmqHnAXYxHJMPyNfnqUr0cktXYwSJhEdS+lsBfKE/Sy2o87Ald7L
	 dAt+xYnnNAULWHlGTSIU4fxXKlTtnJsgZ/NDn8G+MS90OXfN5quPZWZbCvdJ0FVHjH
	 kO7eUA+CBRjnd7eyNSAzRzGpvKGtQ3uRoLrPWj3EY2R2CAS7sk9xiMywyuOdEG0ogm
	 4NvY7L28TQYShCOhhYTNu7tEcYmZPXPkOlDa2dq7mD4Z4UiLcVNNZQJuknqzRBJ80o
	 Qrk74Txz7lxsQ==
Message-ID: <sashiko-outbox-275002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 30/40] nitro_enclaves: Count multiplexed interrupts
 under debugfs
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
In-Reply-To: <e48e3916984557d4456d01622d9fa30f6da99910.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <e48e3916984557d4456d01622d9fa30f6da99910.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:09 +0000
X-Stat-Signature: nenu5wqokkfwojtxjjdzdfdrmheieft1
X-Rspam-User:
X-Rspamd-Queue-Id: C8ED6A000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502811-308958
X-HE-Meta: U2FsdGVkX19f37IWsRZEAXqeVZi08HYif+7VKMiqIGyviKACg9de5JNtpVVIqsXlbIIwZ/CrbEWIVhpH4Uj1hK9ydEPgdk7DxwnTfhmJQkoh3T+2rBDgS1/aO9Pqz25DGSa7hsHbLGb5Bi0TZPT46RxAC4+C1uCNC9f064CZg75PUqJXMjiEfTqsmwUEb/KL1ykgnIvNvMCeR60ziwkU9YoXgEwW6jMwASpq1Gr3E4/3VGSxyghAuleFD+fYWukcxcUJ9nALAHPkFN5egrzHP2ytJGsPxdy/YjBWcOzhiLA/xfVlr51Mu3Zm7y4lcM/f1UNzJLBIhKqA9O49FQ0xUauUGzqQIZCIoVzMwtqiG6gZREj/UsTnOV0NPypdeuNKGEioWK/MT6oCtCyM4U7NUTzafwQ0J3f4oPl8MhVdzJAV/JBL/xX73vXV1r7poTHOERXTQffonzBOQ7CMq06KYYeUzrGjkH02Khn/BeENjPOkGiKFgeX0pTnnRoEBzppdOwFImtka9nZRgP+jgbFNZWTDi/CXguOfX4SGeABbezp1I7bx/8Aplr5WlmfWtLwlKTY1Z4FPq2IJgj2AmG5OAs/CZC8c6vyhl9TMd8GMaCPg42Cf1dCtm2sPcO3+wWQX/2VYQy/RgoV5uwmBV2B4eRzeFIYZDbsOdm0CkZ24WhTByvocqYtZtT3zN7HtHRUKpTScEtCrqWXcwQuNVF6zpj8yD2jeWaoNQqFSG4oNgcUcrcMDC2c97Sq0GV3K8p1xj65yJoMVczCnVbNxTSzUYRdxleFuLBavxKyLZ5fw5RPzq3H23PugXMStrhrmk475Ucv92fjY1nb9bsSKaW710nWbmeYNHWYIdUBgmGK078Js+4Q6nCuup2PvNusoIAPOXpWHhOYxwmdysPlaMY/Gj8lp0FAxgLEIRrOguCfgE98ORxsyrFygTpZesTUdKxXizzcBwbtYj4G1xuj13NO
 rrinINNs
 5ioiYjk9hKGpmIbdG0VOg6HVaJdFYq3/xyR3Q8vP0y1nf1PP/qoUq/fvCPJRpJgODDZryU2PTzxdnMeNZsBlihXkFngFKjcQ6if2ftMwlxGMKcN6ZighjT/dzrczGuLkHyQ6sv2XPTDQSHX9F9Wz5G/6e+lm+qGcCWAR6hSDEW2uoXVM7XGH8Qjy54DztzjhzwVFNK+dDtR6nroDYxG2uqPg+JPkDl9IK0Q5gR8dbb8fS5n1s3WuLXiMtDey9a8To6gQFXDX7daw8bhxALH9un26CX+Jh3GBDfHI/LThMu4XXJSxMh6q8czSE5ITDt3CKVMM4XgZWPJ8taWey9Q0106kYfdNYLtF4g+ncfA65FhgfRtY7CGNvuHSGP7WamE5xhgCHtz+72P4yKtqzEkYGnnouf34ORqI3zR+357HSTWh/gbGViQlzBa3tQvmtQ9KBj0vwBVF44JQy09sgM/Hmrk9KGZoJBqwXTL/fzC2nr23qyCn0ap3SBLe1eUjHv0sIvV/r+5+Jy9n6yglt5OozS6FRmF+ieSbr6uZyo15AwHt1pcLZTC0xZHlN229OHsDVvbLbzO0airedNagh6gtgNRlIsHI0wAFaMnxGw0bt9Wokk5FujQZd8WYoPkguxw+LIY7LC0RWJzEAJPtDMKReQuTxTGtBehB6zyT1+nUfZOPVbwZFSI0EjYlbwnJwyVemJ48mqf2MVgVD9KwonvkW3g2eJhYe8NgUlZU6/QQ+wkS4Lah3eooWytDxe/tRYBm60uVZpjYZzM7TpffCws162/WNNHMNLAv4Nverk7sjFTPJ4S5KLWJRE7FENI8ppvTH9Kc0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nitro_enclaves: debugfs dir created outside ne_devs.lock in
  ne_mux_setup()
- [Medium] nitro_enclaves: cacheline false sharing and per-bit atomics
  in ne_mux_vec
- [Medium] nitro_enclaves: false sharing on ne_mux_binding nr_signals in
  ne_mux_scan()
- [Low] nitro_enclaves: ne_notifications_show() rescans notify_xa via
  single_open()
--

commit e97ce01ff38bb62815fe2af15122d3cd8816cfef
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Count multiplexed interrupts under debugfs

This commit adds per-vector interrupt and delivery counters plus
per-binding signal counters to the interrupt multiplexer, and exposes
them through debugfs files under /sys/kernel/debug/nitro_enclaves/.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index e67ec15946f58..096be948cba08 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> +static int ne_notifications_show(struct seq_file *s, void *unused)
> +{
> +	struct ne_pci_dev *ne_pci_dev =3D s->private;
> +	struct ne_mux_binding *binding =3D NULL;
> +	unsigned long notify_index =3D 0;
> +
> +	seq_puts(s, "index vector bit signals\n");
> +
> +	/*
> +	 * A replaced or erased binding is freed after a grace period by
> +	 * ne_mux_binding_free_rcu(), so hold the RCU read side across the walk
> +	 * the way ne_mux_handler() does. seq_printf() renders into the
> +	 * seq_file buffer and does not sleep.
> +	 */
> +	rcu_read_lock();
> +
> +	xa_for_each(&ne_pci_dev->notify_xa, notify_index, binding)
> +		seq_printf(s, "%5lu %6lu %3lu %7lld\n",
> +			   notify_index,
> +			   notify_index % ne_pci_dev->mux_nr_vecs,
> +			   notify_index / ne_pci_dev->mux_nr_vecs,
> +			   atomic64_read(&binding->nr_signals));
> +
> +	rcu_read_unlock();
> +
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(ne_notifications);

[Severity: Low]
Can ne_notifications_show() trigger repeated full XArray walks and long
RCU read-side hold times when many notifications are bound?

Because DEFINE_SHOW_ATTRIBUTE() uses single_open() and the loop does not
check seq_has_overflowed(s), overflowing the initial 4 KiB buffer (after
about 162 bindings) makes seq_read_iter() double the buffer and restart
from index 0 on every pass.  With up to 65,536 possible u16 notify
indices, a single read can allocate up to ~2 MiB and hold rcu_read_lock()
across the entire table on each retry, delaying grace periods such as
synchronize_rcu() in ne_del_notify_eventfd().

Using struct seq_operations with xa_find() and xa_find_after() would
stream entries page-by-page with bounded memory and short RCU sections.

[ ... ]

> @@ -873,6 +950,13 @@ static int ne_mux_setup(struct pci_dev *pdev)
>  		ne_pci_dev->mux[i].irq_requested =3D true;
>  	}
> =20
> +	ne_pci_dev->debugfs_dir =3D debugfs_create_dir("nitro_enclaves", NULL);
> +
> +	debugfs_create_file("mux_vectors", 0400, ne_pci_dev->debugfs_dir,
> +			    ne_pci_dev, &ne_mux_vectors_fops);
> +	debugfs_create_file("notifications", 0400, ne_pci_dev->debugfs_dir,
> +			    ne_pci_dev, &ne_notifications_fops);
> +
>  	return 0;
> =20
>  teardown_mux:

[Severity: Medium]
Can creating the global nitro_enclaves debugfs directory in ne_mux_setup()
race with another device's probe or removal and leave the bound device
without debugfs files?

ne_pci_probe() calls ne_mux_setup() before taking ne_devs.lock and
checking ne_devs.ne_pci_dev, and on error unwind it drops ne_devs.lock
before calling ne_mux_teardown():

CPU0 (device A)                   CPU1 (device B)
ne_pci_remove()
  down_write(&ne_devs.lock)
  ...
                                  ne_pci_probe()
                                    ne_mux_setup()
                                      debugfs_create_dir(...)  <-- -EEXIST
                                    down_write(&ne_devs.lock)  (waits)
  ne_mux_teardown()
    debugfs_remove_recursive()
  up_write(&ne_devs.lock)
                                    ne_devs.ne_pci_dev =3D ne_pci_dev
                                      <-- bound with no debugfs dir

The same permanent loss can happen with two concurrent probes, and even a
sequential probe of a second device logs an -EEXIST error or briefly
exposes debugfs files before failing with -EBUSY.  Creating the directory
after claiming ne_devs.ne_pci_dev under ne_devs.lock and removing it
before releasing ne_devs.lock would avoid these races.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.h
> index 75e57051843f8..3731772b51e6d 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h

[ ... ]

> @@ -681,6 +686,8 @@ struct ne_slot_pool_run {
>  struct ne_mux_vec {
>  	u64			*bitmap;
>  	u32			max_bit;
> +	atomic64_t		nr_interrupts;
> +	atomic64_t		nr_delivered;
>  	struct ne_pci_dev	*ne_pci_dev;
>  	u32			vec_rel;
>  	bool			irq_requested;

[Severity: Medium]
Does adding nr_interrupts and nr_delivered to struct ne_mux_vec introduce
cross-CPU cacheline false sharing in the interrupt hot path?

Previously, struct ne_mux_vec was 32 bytes and read-only during interrupt
handling, so ne_pci_dev->mux[] stayed shared across CPUs.  Growing it to
48 bytes without cacheline alignment makes adjacent entries in mux[] share
64-byte (and 128-byte) cachelines, so CPUs servicing neighboring MSI-X
vectors concurrently bounce those cachelines on every interrupt, even when
debugfs is never read.

In addition, ne_mux_handler() uses atomic64_inc() on nr_interrupts even
though the per-IRQ handler is its sole writer, and ne_mux_scan() calls
atomic64_inc(&mux_vec->nr_delivered) for every bit in the inner loop
instead of adding a local count once per scan.  Aligning struct ne_mux_vec
with ____cacheline_aligned_in_smp, dropping the atomic RMW for
nr_interrupts, and batching nr_delivered per scan would avoid this
overhead.

> @@ -693,10 +700,13 @@ struct ne_mux_vec {
>   * @rcu:			Head used to free the binding after a grace
>   *				period, so that an interrupt handler which
>   *				already loaded it can still dereference it.
> + * @nr_signals:			Times @ctx has been signalled for this
> + *				notification.
>   */
>  struct ne_mux_binding {
>  	struct eventfd_ctx	*ctx;
>  	struct rcu_head		rcu;
> +	atomic64_t		nr_signals;
>  };

[Severity: Medium]
Does updating binding->nr_signals in ne_mux_scan() cause cacheline false
sharing across bindings serviced on different MSI-X vectors?

struct ne_mux_binding is 32 bytes and allocated sequentially from
kmalloc-32 in ne_set_notify_eventfd(), which stripes consecutive
notify_index values across distinct vectors (notify_index % nr_vecs).
Previously, bindings were read-only in ne_mux_scan(), but now
atomic64_inc(&binding->nr_signals) dirties a cacheline shared by two
bindings on 64-byte systems (four on 128-byte systems), invalidating the
neighboring binding's ctx pointer and counter on other CPUs under
concurrent multi-queue traffic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D30

