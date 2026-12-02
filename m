Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 809E1606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vb4llxWk
Received: by kanga.kvack.org (Postfix)
	id 912E56B05BD; Wed,  2 Dec 2026 12:55:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8EB166B0606; Wed,  2 Dec 2026 12:55:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 828316B0607; Wed,  2 Dec 2026 12:55:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5E2B06B05BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:55:15 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D98BB40225
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:55:14 +0000 (UTC)
X-FDA: 85499794548.22.D776797
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3000D4000A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:55:12 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vb4llxWk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796234113;
	b=Nv0fWycECilqtivyuKyK/xvtc71wzDFndUfv+lqzCpGWOYSHHE7Nj9HZSwkNFBcG7k7GVG
	ieyzJg5BWnZppYVpIaQ8MS6LWI42Bb5rImqqcYkgbUHu8fZ4pwHaJn2SEpEQW13MHtfe1m
	oI73UqMbzpo2QvnPZheAERq7fsM48Js=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796234113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4GcqlQ1xm6/uoJcUH9kVMVi2YK0Bt1yqxHLsYnD+mzk=;
	b=R8IYt3XK4m0W8LHrv0SQAvgqhK07di/xSxZjefym9jjOO3lrTEXjIr0YG1JEkj1C28BnO7
	DNXXu79QFN8sri2A78UuOKVP1g0NqdHy4W/BsDjBoiXiDC/Y6vfO3WFuD2cRYCngtIC168
	Mbfvx3QtUkW16A3cIbYWqSeD/gVXQX4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vb4llxWk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0F48744E73;
	Wed,  2 Dec 2026 17:55:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDFAE1F00893;
	Wed,  2 Dec 2026 17:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234111;
	bh=4GcqlQ1xm6/uoJcUH9kVMVi2YK0Bt1yqxHLsYnD+mzk=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=Vb4llxWksLxYDT890AIeohfgsiWKX5erZnYchNfEKvZW6md2QipLumc5HZf6kvoiY
	 d5D2lBXJwjafDEGBTEnW5CX0Lip7RqWI5UnAYEm/RMhZoQM5hheqytIU624lE6PK9D
	 NkUuFr4dVWv+nnWecCnTBup4r/3/A37mHDO82eoOyS0F5PDxrA3OyPRTlifALyda3f
	 K2kjMhCI4K6ML9Bq1Gykv17YkMYTlGi64sOtrUMw0jcFU47KFEo1JhVl1AqOFm0rDA
	 r05oXvRD7Qwr5/nnUVB95vhVsXD8lGmyxCiV/2GBxMPihfmQMQgIIShdun74kBqplN
	 2mRWYswBV4xWg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 18:55:01 +0100
Message-Id: <DNAFUIDQJEFT.36BDC1KS4OQZ4@kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v4 1/5] rust: vfio: add common VFIO device handling
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, "Zhi Wang"
 <zhiw@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <20261127224928.1511382-2-xinmengs@nvidia.com>
 <DNADDE14I0HB.3TQR1MAEOW81T@garyguo.net>
In-Reply-To: <DNADDE14I0HB.3TQR1MAEOW81T@garyguo.net>
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 3000D4000A
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xxwsuqz78phkmo5z8qmenxw7g8wqxdzx
X-Rspam-User:
X-HE-Tag: 1796234112-431185
X-HE-Meta: U2FsdGVkX1+aeCzUd5OJIqOxE5qH6MMusgyadNzRVQG3LbsfusztwHeJ9RnVk2ibUP5CSZ3CRCPwRwNi0nX6WiUlSDPKscG2+I3mKOhjuTsBViCNS8lWrrRBGTY5nJckWP9YTLbMlwn3nhFOE93NoHTemPqbslG2gC1x2Sp9n1A2QhqANhrkloPZG466Txp5PKkjWoXTa7eS/w8JtTyN5BluJzvCbH63hPJqA6+e4AUP36wiISmjDPhYJzyqPoMktH6rMWdZiw8QaJ0Po89Egogiu8R1uUSf7otuuxf3uSX9kcicRYvWcQnGEShu5tWbM5avbGh7KXY9yV8XYHdvpVmGblUNbjwfIQf5FbRGpv6hY6J64RhdyW3Ye/nnZ7SwKj0KEmB1Xq8qjh4r48xzWDrDe5bOTVJd5rrJY0XLS1CDwSkElOdvHfY9uUvyGCMqHgsT5j11ZICTgbUz3BieSDnKl8qk4CWqRXp1OGGoPcxLf4dDwGRjQHfCmh9VrxcIz844b9yJ9gzsJm4ZfkR2H597fCE0l1k8j8GtreRapwBppl5ETOI4vDapTPmvU05Aek3PEPQKZf/N3/4u1jLMJ+FJlNb3Kml5/D9UX9iMhJmEF2g/jfilY7h0J8DCWD91/QjAPyZPBC+WjcwKED/0c8Wn28ljnYdzMd7pASQwr1pND3NqUPWOxRirkJ9Xo9QOBMnXNqzVdaaEUC/u37GoE3sBltsnAOOTNviQpfuACq682QkQ3bH/wp4EmNJdB6NchJYTM84opXamuLYqFkhaER+MzZikjBKRbrxyCXfsc4pat8pjSHOkpmcnoMD7F+6Xch3p0zV8CXUuyFXEyDJef4Z1BIA8mQai0O+Xi1hu6K2w1KlI5ihUJX0fKlTNcagUY3TF8TrMDpkTFgzZylWFmOwD2a5mFnC9WJ3nJ1h/yZ44TaFvw7ssI0EBVVKZSTi9Jr9STol4AV4ja3vCLmO
 ntCTrWEg
 ibc/94vGUgy1zTE91e/pQQIdx+5imsM0EwMbzZHc0zTOR5HXFYVcl8TR+pmGbQypRZEjPiVqnvwPe9BVxkajCdsXcR7SNBMOZA7Nvbb6EUDa+4dxyFgzT2cpVp62NLR1GKdmZLPYTl0mEzbN8fKruXRUVetAU5ibUSv3fpRVZef8EYn3qEn7YwFS/yx3LWYMhOhgZ5Nf5V88Qx54Gpd8MnCHRVtkj/C40bStqeY+iQcaUtl/bOKiAkcshyD3rC7lEbIHgOWYVRbidToPwjjeaS4PW7hT3zarPeagK94JHGQVVHxvwVlNbX4l4d1WMq7fDQukDMtEckSHA4HIOMpKHu4kLQ0nPbHepAj3I3+Cx7bEn22yejCjzpSWd532Mn/1W5TJg0alhgrYfmbdOotLpVGSRKWf8YOPhRNifFC3D5k3Dtf0AVDjhu0rOrmlpYGCxhUgs2KbqVW1kK0a7DfjGsYqsBx++Z0WEvuNnCHJH3YeGldhHFQszsfBIMGBkbUEv8npzavNpP1vl4NpFzevMmS2xYwOKQLoqcShV6gvgz/Zt8+BH4O4iiQFZ0JEE5xwMEMrYYkMTFzmeycc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 4:58 PM CET, Gary Guo wrote:
> On Fri Nov 27, 2026 at 10:49 PM GMT, Simon Song wrote:
>>  rust/bindings/bindings_helper.h |   2 +
>>  rust/kernel/lib.rs              |   2 +
>>  rust/kernel/vfio.rs             | 454 ++++++++++++++++++++++++++++++++
>
> I'd prefer this to be placed in vfio/mod.rs so it's in the same directory=
 as vfio/pci.rs.

This is independent of this series, but I think we should settle on a conve=
ntion
eventually. Originally the convention that is also used here was the predom=
inant
one (and it probably still is, I didn't check). We got more of the mod.rs o=
nes
recently though.

Personally, I prefer the former, but I'd even more prefer consistency.

>> +/// The data the driver of a [`Device`] shares with its callbacks.
>> +///
>> +/// Bus-specific operations traits extend this trait.
>> +pub trait Operations: Sized + Send + Sync + 'static {
>> +    /// Data owned by the registration and passed to VFIO callbacks.
>> +    ///
>> +    /// It can borrow resources of the driver's binding for `'reg`. Per=
-device state lives here.
>> +    type RegistrationData<'reg>: Send + Sync + 'reg;
>> +
>> +    /// Data shared by callbacks from the first successful open until t=
he last close.
>> +    ///
>> +    /// It can borrow the registration data, of lifetime `'reg`, for `'=
open`.
>> +    type OpenData<'open, 'reg: 'open>: Send + Sync + 'open;
>
> The lifetime here is confusing. `'open` is actually the lifetime borrowed=
 from
> `'reg`, and the `'reg` is lifetime borrowed (usually) from the device.

I think it's reasonable if this is read as 'reg is the lifetime Registratio=
nData
is constrained by and 'open is the lifetime OpenData is constrained by; sin=
ce
OpenData may borrow RegistrationData, we require 'reg: 'open.

With that reading, I think the above shouldn't say "the registration data, =
of
lifetime `'reg`" though, as this is misleading.

That said, I can see why you say it is confusing if you read it as "borrows=
".

In this case we'd probably want something like

	type RegistrationData<'a>: Send + Sync + 'a;

	type OpenData<'reg, 'a: 'reg>: Send + Sync + 'reg;

'a is usually the lifetime of borrowed device resources, so it could also b=
e
called 'res.

I'm fine with both; but in case of the latter I'd probably prefer 'res over=
 'a.

>> +#[expect(dead_code)]
>> +impl<Raw, T: Operations> DeviceBase<Raw, T> {
>> +    /// Publishes the registration data passed to callbacks.
>> +    ///
>> +    /// Returns [`EBUSY`] if registration data has been published befor=
e, so that a device can
>> +    /// be registered at most once.
>> +    ///
>> +    /// # Safety
>> +    ///
>> +    /// The caller must serialize calls for this device. `data` must po=
int to pinned data that
>> +    /// remains valid until the device has been unregistered or, if reg=
istration fails, is not
>> +    /// accessed through this device.
>> +    unsafe fn publish_registration_data<'reg>(
>> +        &self,
>> +        data: NonNull<T::RegistrationData<'reg>>,
>> +    ) -> Result {
>> +        // SAFETY: The caller serializes publication, and callbacks onl=
y read the slot.
>> +        if unsafe { (*self.data.reg_data.get()).is_some() } {
>> +            return Err(EBUSY);
>> +        }
>
> This looks quite strange.
>
> I believe this is only here so you can never call `Registration::new()` t=
wice.
> But this raises the question on why you'd want the user to create the dev=
ice
> first before giving it to the registration.
>
> I think this should be one of the either approach:
>
> - Never allow user to create the device directly. Create it inside regist=
ration
>   and expose it to the user via registration only.
>
> - (drm approach) If there're some configuration needed on the device befo=
re
>   registering, create a `UnregisteredDevice` (or `UnpublishedRegistration=
`)
>   type. It is then converted to a `Registration`.

I think this is fair and in my PoC I did it that way to make it a bit more
accessible reading it coming from C; I think it should be the former for no=
w.

>> +/// Opaque wrapper around a `char __user *` buffer from a VFIO read or =
write callback.
>> +///
>> +/// Provides bounds-checked copying of kernel data into the user-space =
buffer.
>> +///
>> +/// This type cannot be constructed by driver code =E2=80=94 it is only=
 created by the
>> +/// callback trampoline.
>> +pub struct UserBuf {
>> +    ptr: UserPtr,
>> +    count: usize,
>> +}
>
> No ad-hoc infrastructure for what's supposed to be in uaccess please. Thi=
s looks
> like like it should just be `User<[u8]>` (the generic user pointer type t=
hat
> integrates with I/O projection); I have that in my plan and I can priorit=
ize it.

IIRC, I did bring this up previously too. I don't think adding the User typ=
e
should be a blocker for this series though.

We should be able to pass a UserSlice in the callbacks and take it from the=
re
with UserSliceReader and UserSliceWriter, e.g. with core_read() taking a
UserSliceWriter as argument.

The only change we need in uaccess is something like this:

diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index f1aecda7a90c..5e95d017b52e 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -15,7 +15,13 @@
     ptr::KnownSize,
     transmute::{AsBytes, FromBytes},
 };
-use core::mem::{size_of, MaybeUninit};
+use core::{
+    cmp,
+    mem::{
+        size_of,
+        MaybeUninit, //
+    }, //
+};
=20
 /// A pointer into userspace.
 ///
@@ -217,6 +223,16 @@ pub struct UserSliceReader {
 }
=20
 impl UserSliceReader {
+    /// Returns the current userspace pointer.
+    pub(crate) fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its=
 current address.
+    pub fn truncate(&mut self, length: usize) {
+        self.length =3D cmp::min(self.length, length);
+    }
+
     /// Skip the provided number of bytes.
     ///
     /// Returns an error if skipping more than the length of the buffer.
@@ -449,6 +465,25 @@ pub struct UserSliceWriter {
 }
=20
 impl UserSliceWriter {
+    /// Returns the current userspace pointer.
+    pub(crate) fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its=
 current address.
+    pub fn truncate(&mut self, length: usize) {
+        self.length =3D cmp::min(self.length, length);
+    }
+
+    /// Skips the provided number of bytes without writing to them.
+    ///
+    /// Returns an error if skipping more than the length of the buffer.
+    pub fn skip(&mut self, num_skip: usize) -> Result {
+        self.length =3D self.length.checked_sub(num_skip).ok_or(EFAULT)?;
+        self.ptr =3D self.as_ptr().wrapping_byte_add(num_skip);
+        Ok(())
+    }
+
     /// Returns the amount of space remaining in this buffer.
     ///
     /// Note that even writing less than this number of bytes may fail.

